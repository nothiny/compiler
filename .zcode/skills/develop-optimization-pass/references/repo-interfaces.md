# Repo interfaces: commands that do the work

Environment first — every shell session:

```bash
cd /home/i_yinzida/compiler-a100-experiment-001
set -a; . ./.env; set +a
```

## Long commands: keep foreground work well under 10 minutes

The session harness terminates a worker after ~600s without output; three
dispatched workers (T043, WTI050, WTI052) died this way mid-run and had to be
recovered by hand. Full test batteries, full-input scans, family scans and any
command expected to run longer than a few minutes run detached (background or
nohup, progress to a log) and are then polled — never a silent foreground
wait. `run_scan.py` writes a `--journal` and supports `--resume`; use them for
every corpus-scale run.

## Entry point: the candidate evaluator

One tool wraps this file's whole chain — staging census, correctness,
witnesses, paired metrics and the off-control — around one switch and one
case set: `tools/optimization/evaluate_candidate.py` (commands in its
section below). Run it instead of hand-assembling the chain. The
per-command sections that follow are the layers it wraps: read them to
know what it does; invoke them directly only when debugging the chain
itself. Even a quick smoke compiles through the canonical staging — the
staging-identity trap has bitten rounds that used an ad-hoc `make_case`
smoke, most recently despite the warning.

## Compile one case and inspect every stage

```python
import importlib.util
from a100c.factory import make_compiler
spec = importlib.util.spec_from_file_location("op", "ops/suite/perf/matmul.py")
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
case = m.make_case(shape=(16,16,16), dtype="float16", seed=30)
art = make_compiler().compile_case(case)
print(art.executable)      # a100c/cache/<key>/operator_exec
```

The cache entry (`a100c/cache/<key>/`) holds `program.S` (full assembly, every
instruction annotated `[opN]` with its source location; peephole rewrites
appear as `[peephole-*]` comments), `stage.tir.txt`, `stage.passes.txt`
(per-pass fired/declined counters with refusal reasons), `stage.plan.txt`,
`stage.mir.lowered.txt` / `stage.mir.legalized.txt` / `stage.mir.allocated.txt`,
`stage.selection.txt`, `artifact.json` (identity, sha256, per-stage stats).
The cache key covers specialization identity + compiler revision + options +
argument layout + pass configuration; switches like `A100C_<NAME>=off` change
the key, so on/off artifacts never collide.

## Static census of emitted forms

Grep/scan `program.S` of freshly compiled cases (see the census pattern in the
branch-fuse round's evidence scripts). Always census artifacts you compiled
yourself from `ops/` (the inner ring) — cached entries may carry other
revisions or heldout provenance, which must never guide development.

## Correctness: run and compare

```bash
python3 tools/run_scan.py run --operator suite/dev/absolute_kernel.py            # one operator, all cases
python3 tools/run_scan.py run --operator <op> --threads 4                        # multi-worker
python3 tools/run_scan.py run --report <dir>/report.json --run-id <id> \
    --journal <dir>/journal.jsonl                          # full corpus, resumable
python3 tools/run_scan.py run --journal <dir>/journal.jsonl --resume            # resume
```

Statuses: `PASS` (executed + compared under the case's own policy),
`COMPILE_REFUSED`, `LAUNCH_FAIL`, `TIMEOUT`, `MISMATCH`, `CASE_FAIL`,
`EVIDENCE_FAIL`. Exit code 0 = the run completed (per-case failures are rows,
not exit failures). Numeric policy comes from the case; never widen it.

## The four witness checks

Two exit-code conventions (do not assume a uniform one):

```bash
python3 tools/check_no_name_dispatch.py [--witness]   # required: no name branching
python3 tools/check_numeric_policy.py   [--witness]
python3 tools/check_stage_barriers.py   [--witness]
# these three: --witness injects a defect and MUST EXIT NONZERO (caught)

python3 tools/check_masked_tails.py     [--witness]
# inverted: --witness builds the degraded (tail-predicate-dropped) artifact
# and requires the ragged CASE to fail; the script exits 0 when that
# demonstration succeeds ("the ragged case FAILS as required") and exits 1
# when the witness is vacuous (the guard stayed intact)
```

## The candidate evaluator: one call for the standard chain

`tools/optimization/evaluate_candidate.py` wraps this file's chain — staging
census (fired/declined counters, emission/allocation stats, the on/off
instruction-stream change surface), execute-and-compare correctness under
each case's own policy, the four witness checks, the paired metric
collection, and the off-control stream comparison — around one switch and
one case set, and writes a single `verdict.json` that carries the cache key
and specialization identity every step actually used (the staging-identity
trap is closed by construction: it stages through the scan driver's own
`enumerated_rows`/`build_case`/native-device path, never an ad-hoc
`make_case`).

```bash
# fast, compile-only (cache hits when the artifacts exist)
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_<NAME> --switch-value off \
  --steps census,offcontrol --out <round-dir>/eval
# the QEMU-bearing steps, one case at a time or the full paired set
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_<NAME> --only attn --steps correctness,paired \
  --out <round-dir>/eval
# the witnesses, positive mode plus the must-fail proof
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_<NAME> --steps witnesses --witness-mode --out <round-dir>/eval
```

The case set defaults to `tools/optimization/paired_cases.json` — maintain
it at each round's close (names, operator/shape/dtype and the closing
round's default-configuration `baseline_per_call` numbers; the paired step
computes both the round delta against them and the same-tree rule marginal
default-vs-switched). The off-control step compares the switched build's
header-stripped instruction stream against `--baseline-program-S` (the same
case compiled at the pre-change revision through the same staging path;
exactly one `--only` case) — byte equality expected; without a baseline it
records `skipped_no_baseline`. Census hard-fails when the switch does not
change the artifact key (an unwired `identity_part()`). An identical
on/off stream on a case is reported as exactly that — the rule does not
change that case's emission; cross-check it against the paired numbers
before claiming a dynamic effect (the small paired cases carry the ±~1%
noise envelope; the matmul16 EDGE_RELOAD smoke on 2026-11-16 found both
streams identical while the round's table carried a -1.14% "def delta"
inside that envelope). Census also reports each config's compile time with
its cache-hit flags (comparable only when both entries were built in the
same session; the binding compile-time check for a rule remains a cold
compile of the heaviest identity — the gdn2 pattern). Exit code 0 means
every executed step's gate held.
Full-set runs with correctness/paired are long: run them detached per the
long-command rule and poll `verdict.json`.

## The declined-weight census: the ranked refusal backlog

`tools/optimization/declined_weight.py` joins the landed rules' REFUSED
forms with per-pc dynamic weights over the paired set (canonical staging +
collect_metrics + the pc manifest, identity-checked) — the widening
round's entry ranking:

```bash
python3 -B tools/optimization/declined_weight.py --out <round-dir>/dw    # all 8
python3 -B tools/optimization/declined_weight.py --only attn --out <dir> # one case
```

It reports per case, ranked across cases: the declined FORMS still present
in the emitted stream with site counts and dynamic weight per call (the
where and how much) — currently `imm-fold:li+add-foldable` and
`branch-fuse:unfused-slt+branch`, one table entry per rule, extensible —
alongside the artifact's declined counters by reason (the why; the matmul16
smoke found exactly the 6 multi-use li+add pairs the imm-fold counter
records). The stream alone cannot prove single-use, so the foldable-looking
mass is a ranking, not a rewrite list: reason disambiguation is the round's
job. Raw per-pc counts and staged objects are deleted after reading unless
`--keep-raw`. The output feeds LEADS.md rows and the exploration round's
entry ranking.

## The tiered full-input policy (full scans cost hours; spend them by trigger)

A full 2,734-case run is dominated by cold compiles and costs hours. It is
owed by TRIGGER, not by every round:

- **Tier A — every round, no exceptions**: the round's own test module
  (positive / refusal / off-switch), the evaluator chain over the paired
  set, the family scans the census says the rule touches, the multi-worker
  spot checks.
- **Tier B — the incremental tier (the default when the round ships
  artifacts that differ from the last bound full run)**: determine the diff
  set — the identities whose artifacts changed — and execute-and-compare
  exactly those (`run_scan.py run --operator <affected> ...`).  The strong
  form compares per-identity digests against the last bound full run's
  per-case `artifact_sha256` (a cold compile sweep; expensive but exact);
  the cheap form derives the set from the census's accept families plus the
  declared affected set.  Unchanged identities REUSE the still-bound
  evidence — recorded as reuse, never assumed.  An unexpected diff-set
  member (outside the declared affected families) is a FINDING, not noise:
  treat it as a defect before closing the round.
- **Tier C — the full run, on enumerated triggers only**: a default flip
  (Flipping-a-default step 6 stays mandatory); the closing round of an
  amortized batch (the deferred ledger must be empty at close); a diff set
  that grew near-full; or the human asks.

Amortization ledger: a round that ships no default-configuration change
(an opt-in rule, a diagnosis-only or design-proposal round) records
`full-input: DEFERRED to the next default-changing round` in its RECORD;
the next default-changing round's full run clears the ledger for every
deferred round since the last bound run. The loop-materialization
precedent (per-round skip, one run on the five-candidate combined tree) is
the shape — the difference is that the deferral is now a recorded rule,
not an ad-hoc scope reduction.

## Flipping a rule's default (the checklist three flips established)

Promoting a behavior switch's default is a round outcome with its own route
(established by A100C_ARG_COALESCE, A100C_MIRPASS_PRED and A100C_IMM_FOLD):

1. the measurement that justifies it: the rule's marginal on the resulting
   default in BOTH judging columns (per-call aggregate and program-region),
   with the pre-flip record left intact in the earlier round's RECORD;
2. `a100c/driver.py`: the field's default flips, its docstring carries the
   measured reason, and the switch direction inverts (an opt-in `...=on`
   becomes an opt-out `...=off`; the switch was already in the artifact
   identity, so no stale cache entry can serve);
3. off-control byte-identity: the opt-out build's instruction stream equals
   the pre-flip default's — save the pre-flip default artifact's
   `program.S` first, then `evaluate_candidate.py ... --baseline-program-S`;
4. `ARCHITECTURE_CONSTRAINTS.json`: revise the affected entries (the pass
   table's switch direction and profitability, the module responsibility
   texts) and re-render AGENTS.md through
   `compiler_agent.architecture.write_agents` (the workflow package on the
   `.env` PYTHONPATH) — never edit the AGENTS.md block by hand;
5. `python3 -m compiler_agent --root . architecture-check
   --declaration-only`: the recorded pre-existing symbol-drift failures are
   re-verified unchanged (stash the round's changes, run, compare) — they
   are pre-existing debt, not a new regression; the revised JSON itself
   must validate and render;
6. full-input regression at the NEW default (a cold cache for every
   identity): background, sharded, journaled; the six pre-existing TIMEOUTs
   are the known baseline;
7. the round's RECORD, INDEX row, Snapshot update, and paired_cases.json
   baseline refresh (both columns).

## The proxy metric: guest dynamic instructions per call

```bash
python3 -B tools/profiling/collect_metrics.py --operator <op> --shape <s> \
    --dtype <dt> --threads 1 --out <evidence-dir>/<name>
```

Stages the case exactly like the scan, runs it twice under QEMU with the full
instruction-count plugin (`--repeats 1` and `--repeats 1+R`), differences to a
steady-state per-call profile, and joins per-pc counts with the compiler-side
manifest (origins: spill/reload/vec-config/memory/const/branch/...).
`metrics.json` → `steady_state.per_call_total` and `.per_call_categories`;
`asm_join` gives per-source-block attribution. Judge quantity: per-call guest
dynamic instructions; QEMU wall time is auxiliary only. The established paired
case set (attn, fd2, lindrop, matmul16, sm17, sm97, softmax, synth — exact
identities in the latest round's RECORD.md) makes before/after comparable.

Three-way comparison: baseline tree (or the recorded baseline numbers) vs
candidate-with-switch-off vs candidate-with-switch-on, same case identities.
The off side's `program.S` should be byte-identical to the baseline emission
for unchanged paths (the `asm_join` digest check).

**Same-identity controls (a recorded trap).** The off-control byte-compare is
only meaningful at the same specialization identity, and the identity depends
on staging: `collect_metrics.py` stages through the harness golden-input
path, while an ad-hoc `make_case(...)` binds scalars differently and lands on
a different identity (branch-fuse round: `f0cf25b0` vs `896d5a68` — the
first off-control diff failed exactly here). Derive the off side from the
metric tool's own compile or a recorded cache key, never from a fresh ad-hoc
`make_case`; if a diff shows whole-file op-index drift (different
legalize/allocation output), suspect an identity mismatch before suspecting
the rule.

## Tests

Each module in `a100c/tests/` is standalone runnable: `python3 a100c/tests/test_emit.py`.
Round tests live beside them (`test_local_materialization.py`,
`test_guarded_narrow_access.py`, `test_k3_lowering_optimizations.py`, ...).
Follow that pattern for a new round's tests; exercise positive rewrites,
refusals and the off-switch in one module.

## Records

One directory per round under `docs/compiler-agent/optimizations/`:
`RECORD.md` (goal/outcome, why, transformation & reuse contract — the seven
fields, validation & measurements, practices, migration recipe) is THE
deliverable the human reads; update `INDEX.md` with one row linking
transformation, IR/structure and outcome; maintain `optimizations/LEADS.md`
at the same close — one row per lead with its status and closure axis.
Record format: the
optimization-record guide in the optimization skill's references. Failed
attempts keep their records; a later success links them, never overwrites.

**Logs, raw counter dumps, staged objects and archives never enter git**
(user directives 2026-11-16; `.gitignore` enforces the classes; two history
rewrites removed them retroactively — see
`docs/compiler-agent/GIT_HISTORY_REWRITE-2.json` for the commit map): the
round's RECORD.md plus the small structured summaries (metrics.json, scan
journals/report.jsons) are the record. `collect_metrics.py` writes raw
per-PC counter dumps (`counts.r*.json`) and a staged `asm/program.o` into
its `--out` directory — delete them (or gzip-and-keep-outside-git) after
reading; never `git add` them. A round that left any of these in the tree
did the bookkeeping wrong.
