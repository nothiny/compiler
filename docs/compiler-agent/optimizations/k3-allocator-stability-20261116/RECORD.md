# OPT-2026-11-16-K3-ALLOCATOR-STABILITY — the arg↔param coalescing
preference (default on) + mir-loop-predicate promoted to DEFAULT ON

Status: **accepted** — the round's question ("allocator stability: make
the loop rotation default-on, or prove it cannot") resolved by
measurement: the +120k mv/call coloring perturbation that kept the
rotation opt-in was NOT forced by interference — it was the greedy
coloring's freedom, and one coalescing preference in the allocator
removes it. The preference lands default-on (A100C_ARG_COALESCE=off
restores the unhinted order byte for byte), the rotation's measured
marginal on the coalescing allocator flips to **-1.49% aggregate
per-call** (positive on 7/8 paired cases), and mir-loop-predicate is
promoted to DEFAULT ON (A100C_MIRPASS_PRED=off restores the head-test
form, contract-revised through ARCHITECTURE_CONSTRAINTS.json + the
AGENTS.md re-render). Full validation chain green; the full-input
regression at the new default is bound below.

## Goal and outcome

Human-directed round three through the develop-optimization-pass
skill, priority: allocator stability (the cross-round retrospective's
§3.1 first successor interface). Baseline tree 20ac647 (the
retrospective session; compiler code unchanged since the loop-rotation
round b0b5b65). Candidate tree = baseline + this round.

Outcome: BOTH halves of the open lead landed. (1) The arg↔param
coalescing preference: attention static mv 96→40 in the default form,
dynamic mv -289,281/call (-61%) and j -321,536/call (-72%) at the
final default. (2) The rotation default flip: the blocker's measured
form (+120,320 mv/call, reproduced this round to the instruction)
dissolves to a 1-mv/iter residue on the two hottest loops and zero on
the rest.

## Why this optimization

The rotation round left mir-loop-predicate opt-in for exactly one
recorded reason: on allocation-pressure-heavy cases the changed CFG
shape triggers a global recoloring whose move traffic (+120,310 mv on
attention) offsets the structural win (-94,720 j), netting +0.04%. The
cross-round retrospective (L17, §3.1) judged the perturbation
"design-property-not-law", listed phi-arg coalescing hints as the
first successor interface, and the next-round input made allocator
stability the first priority. This round attacked exactly that
interface.

## Diagnosis first: what the +120k mv actually was

Fresh paired collections on attention (pre-change default vs
rotation-on), joined per-pc with the manifest (mnemonic × enclosing
block, stub labels attributed to themselves) reproduced the recorded
numbers exactly — **mv +120,320 / j -94,720 / net +0.04%** — and the
per-loop accounting (stubs merged into their target loops) located
every instruction:

- **j winners (-94,720)**: loops whose rotated back edge needed no
  move stub (the branch goes straight to the body — krrows24 -32,768,
  prc14 -32,768, prk13 -16,896, krcols23 -1,536, plus ~15 smaller
  loops' eliminated head-exit jumps).
- **mv losers (+120,320)**: loops whose rotated back edge needed MORE
  moves than the old head-test back edge, landing in brc stubs —
  chunk12/22 (+32,768 each: 2 mv/iter vs 1), chunk6 (+32,256: 1 vs 0),
  chunk20 (+31,744).
- **Neutral**: chunk9/chunk18 (the hottest loops) paid 2 mv/iter in
  BOTH forms — the moves moved from the back edge into the stub.

The mechanism, verified against the MIR and the emitted registers: a
**branch arg and its position-matched target param have no
interference edge** (branch args interfere only with co-args of the
same edge; block params only with co-params at the same block entry;
a param is a def at its own block's entry, so it is never live-in
there). Whether the pair lands on one physical register — and the
emitter's `parallel_move` elides the move — is pure greedy-coloring
freedom: the candidate order has no term for it. In the head-test form
the head block acts as a renaming buffer whose params can coincide
with BOTH sides; in the rotated form the body's own params carry the
values, and the coloring happened to coincide less often. Nothing
forced the difference: on the loser loops the param's last use is the
increment whose result IS the back arg (the rotated compare reads the
incremented value), so the pair is coalescable in both forms.

## Transformation and reuse contracts

### The arg↔param coalescing preference (DEFAULT ON:
A100C_ARG_COALESCE=off restores)

- **Match** (`mir/v1`, inside `_try_color`'s greedy candidate scan): a
  block parameter P of block B at position i and a branch-argument
  value A at position i of an incoming edge (X → B) — `br` args or
  `brc` true/false args, in either direction (param → its incoming
  args, arg → its target param). Real before-example (attention
  default, chunk9): the back edge `br [t0.new_counter, t1.new_pid] ->
  chunk9_head(counter=t2, pid=s1)` emitted `mv t2, t0; mv s1, t1` per
  iteration with no interference edge between the pairs.
- **Legality**: the hint reorders ONLY the candidate preference — the
  chosen register still passes every existing gate (interference
  `taken`/`avoid`, span/alignment candidates, the T042 mask-group
  forms in both directions, fixed precoloring), so a hint can only
  pick a register the plain greedy could legally have picked. Proof
  mechanisms: the unchanged `_interference` graph, the post-coloring
  `_check_group_overlap` assert, the MIR verifier (no MIR op is added,
  moved or rewritten — only `assignment[rid]` differs), and the
  emitter's unchanged `parallel_move` (more elided pairs = fewer
  pending moves; cycles still break through the scratch slot). The
  refusal case is real and tested: an arg that is ALSO live inside the
  target block interferes with the param there (block-entry params
  interfere with everything live-in), the hint declines blocked, and
  the move correctly remains.
- **Transform**: when coloring value v, try the already-assigned
  registers of v's position-matched buddies first — back-edge buddies
  before entry-edge ones (an edge X→B with `index[B] <= index[X.name]`,
  the same reverse-order test `_loop_depths` uses; the carried edge
  executes per iteration, the entry edge once) — then fall through to
  the normal candidate order. After-example (same loop, hinted):
  `phys(head.counter) == phys(new_counter)`, the per-iteration moves
  gone; on the rotated form the free back edge leaves the brc's
  true-edge move sequence empty, so the branch-fuse bare-stub
  elimination retargets it straight to the body (no stub, no j).
- **Profitability (measured)**: every elided edge move is -1 dynamic
  instruction per execution of that edge; on the 32,256-iteration hot
  loops each coincidence is ~32k instructions/call. Default
  configuration, program-region (deterministic), all 8 paired cases:
  **-1.07% .. -2.93%, aggregate per-call -2.00%, zero regressions**
  (matmul16's per-call +1.28% is its program-region -1.61% under the
  ±10-25% per-call noise band). Counters on attention: fired 794,
  declined_blocked 108, declined_uncolored 1,733 (per spill round,
  aggregated into `stages.allocation`).
- **Refusal** (counted, observable): `coalesce_declined_blocked` (a
  colored buddy existed but interference/avoid/class/span rejected
  every hinted register — the move stays, correctness preserved) and
  `coalesce_declined_uncolored` (every buddy colors later; the second
  side's own hint then decides the pair).
- **Analysis deps**: the CFG's `branch_args` (already walked by
  `_interference`), the block index order, the in-progress
  `assignment`; rebuilt every spill round (splits replace edge args
  with fresh reload vregs and the preference must follow the CURRENT
  pairs); invalidates nothing downstream — the coloring is the last
  consumer, and legalisation/selection have already run.
- **Placement**: `_try_color` in `a100c/backend/allocate.py` — the
  first position that can see the pattern: the move exists precisely
  because `phys(param) != phys(arg)`, a fact that only exists while
  colors are being assigned; no earlier stage owns physical registers
  and the emitter cannot change them. This is the retrospective's
  successor interface #3 (phi-arg coalescing hints), which also
  subsumes the P3 join-relay class's root cause.

### mir-loop-predicate promoted to DEFAULT ON (contract-revised)

The pass's seven-field contract is unchanged (see the loop-rotation
RECORD); what changed is the default and its measured basis:
`mir_loop_predicate: bool = True`, opt-out A100C_MIRPASS_PRED=off
(identity_part marks `no-mir-loop-predicate` when off — the switch was
already in the artifact identity, so no stale cache entry can serve).
ARCHITECTURE_CONSTRAINTS.json revised (the pass entry's switch
direction and profitability; the mir_optimize.py and allocate.py
responsibility texts) and AGENTS.md re-rendered through
`architecture.write_agents`. The `architecture-check
--declaration-only` invocation required by the flip route FAILS with
pre-existing schema-drift errors (expected symbols `MIRFunction`,
`allocate_registers`, ... that the current tree never had) — verified
byte-identical at HEAD 20ac647 with this round's changes stashed; the
JSON revision itself validates and renders. Recorded here as an
environment fact, not a round defect.

## Validation and measurements

Commands and evidence under `evidence/`; all staging through the
evaluator/canonical scan path (the staging-identity trap bit once this
round — an ad-hoc `make_case` smoke landed on identity 896d5a68
instead of the canonical f0cf25b0 and was discarded; the same pair the
branch-fuse round recorded). `evidence/paired-final/default-*.json`
are the PRE-FLIP default (hint on, rotation off) and `switched-*.json`
the final default (both on) — collected at the pre-flip revision whose
on-path emission is instruction-stream-identical to the final tree
(verified: the final default's cache entry and the pre-flip switched
entry emit identical 1,412-line streams; the sha/key delta is the
revision digest and the embedded object-name hash).

- **Tests**: `a100c/tests/test_arg_coalesce.py` (new, 9 checks: the
  buddy map's back-edge-first order; fired-coincide on the counted
  form; the blocked refusal keeping different registers + the counter;
  the off state's missing counters + complete assignment; identity_part;
  pipeline fires (attention fired=400, static mv 115→59 at that
  staging); distinct cache keys; execution match t1/t4 both configs) —
  all PASS. `test_mir_passes.py` updated for the flipped default
  (mp-stage-on-by-default: 23 rotations on attention; mp-stage-off-
  opts-out) — all PASS. Adjacent battery green: test_allocate,
  test_emit, test_branch_fuse, test_driver_cache.
- **Correctness** (evaluator, 8 paired cases × both configurations ×
  t1/t4): **32/32 PASS** under each case's own policy.
- **Witnesses** (`--witness-mode`): **8/8 gates ok** — no-name-dispatch
  positive + witness caught; numeric policy; stage barriers; masked
  tails (the inverted exit-0 convention) both modes.
- **Off-controls** (byte-identical instruction streams at the canonical
  identity f0cf25b0): A100C_ARG_COALESCE=off at this tree == the
  pre-change default artifact; A100C_MIRPASS_PRED=off at this tree ==
  the pre-flip default (hint-on, rotation-off) saved baseline. Both
  rollbacks exact.
- **Multi-worker**: **81/81 PASS at threads 2/4/8** (frobenius
  two-phase 3 shapes, vdot_kernel_complex 6, attention 9, flash_decode
  9) at the new default.
- **Compile time** (the L27 discipline, budget-marginal identity,
  cold): chunk_gdn2_fwd_kernel_inter_solve_fused [17] f16 **161.4s**
  vs the rotation round's 167.4s (f32 91.0 vs 93.6; bf16 168.8 cold
  where the previous round's row was a 0.1s cache hit) — the new
  default compiles the heaviest identity FASTER (rotation removes
  blocks; the hint map is one linear pass per spill round), far inside
  the 600s per-case budget.
- **Paired metrics** (per-call guest dynamic instructions; small cases
  judged on the deterministic program-region column per the case
  library's rule; the pre-change default is the rotation round's
  closing default):

  | case | pre-change (per-call / pgm) | +hint (per-call / pgm) | hint delta | final: +hint+rot (per-call / pgm) | rotation marginal |
  |---|---:|---:|---:|---:|---:|
  | attention [4,4,32,64] f16 | 14,822,471 / 13,626,534 | 14,460,524 / 13,264,547 | -2.44% / -2.66% | **14,188,652 / 12,992,675** | **-1.88% / -2.05%** |
  | flash_decode [2,2,32,32] bf16 | 106,607 / 80,655 | 104,971 / 79,028 | -1.53% / -2.02% | **103,916 / 78,004** | -1.00% / -1.29% |
  | linear-dropout [16,128,128] f16 | 6,610,031 / 6,372,651 | 6,542,057 / 6,304,677 | -1.03% / -1.07% | **6,499,793 / 6,262,421** | -0.65% / -0.67% |
  | matmul16 [16,16,16] f16 | 22,085 / 14,624 | 22,368 / 14,388 | +1.28%† / -1.61% | **21,954 / 14,239** | -1.85% / -1.03% |
  | softmax-single [20,17] f16 | 73,060 / 60,892 | 71,605 / 59,437 | -1.99% / -2.39% | **70,529 / 58,345** | -1.50% / -1.84% |
  | softmax-inner [97] f16 | 8,132 / 6,455 | 7,959 / 6,266 | -2.12% / -2.93% | **7,876 / 6,191** | -1.04% / -1.20% |
  | softmax_log [4,97] f32 | 119,083 / 91,172 | 117,724 / 89,813 | -1.14% / -1.49% | **117,948 / 90,037** | +0.19% / +0.25% (inside ±1%) |
  | synthesis [1,4,16,64] f32 | 203,396 / 135,107 | 199,359 / 131,802 | -1.98% / -2.45% | **195,975 / 128,726** | -1.70% / -2.33% |

  Aggregate per-call: the preference alone **-2.00%**; the final
  default (hint + rotation) **-3.45%** vs the pre-change default; the
  rotation's marginal on the coalescing allocator **-1.49%**
  (positive on 7/8; softmax_log inside its noise envelope) — the flip
  decision's measured basis, against the pre-flip record's +0.04%.
  †matmul16's per-call column carries the documented noise band; its
  program-region is the judged quantity.

- **Dynamic attribution** (attention, final default vs pre-change
  default, per-pc join): **mv 474,117 → 184,836 (-289,281, -61%)**,
  **j 446,466 → 124,930 (-321,536, -72%)**, ld/sd -7,681 each, addi
  -6,656. Per loop: chunk12/20/22 and stg8/11/21 back edges fully free
  (0 mv/iter); chunk9/18 at ~1 mv/iter (one coalescable pair declined —
  the residue is honest declined-blocked traffic, not a defect class).
- **Full-input regression** (run `allocstab-full`, all 2,734 cases at
  the new default — arg<->param coalescing + loop rotation both on,
  cold compile for every identity — serial prefix + 4 parallel operator
  shards with journaled resume): **2,734 cases: 2,728 PASS + 6 TIMEOUT,
  exactly the pre-existing six** (complex_svd [17] ×3, deconv3d
  [1,4,8,8,8] ×3, "case budget exceeded" — the recorded compile-time
  baseline), **zero new non-PASS**. Evidence:
  `evidence/full-input/` (shard0..3 reports + the union summary).

## Good and bad practices (this round's lessons)

- **Attribute before designing** (observed): the +120k mv could have
  been read as "interference forced by the rotated shape" (a
  plausible-sounding structural story — the compare keeping the param
  live past the increment). The per-pc join disproved it in one table:
  no interference edge exists on the loser loops, the moves were pure
  candidate-order freedom. The fix follows the attribution, not the
  story.
- **A move's legality and its profitability are separate questions the
  allocator answers in one place** (observed): the interference graph
  already contained everything needed to know the pairs were
  coalescable; what was missing was a preference term in the candidate
  order. The smallest possible change (reorder candidates) removed 61%
  of attention's dynamic moves without touching a single legality
  check.
- **The hint is form-agnostic** (observed): it fires on head-test back
  edges, rotated self-loop back edges, identity edges and entry edges
  alike — the -2.00% default-configuration win exists WITHOUT the
  rotation. A stability fix should be measured on the unchanged form
  first; the rotation then rides on it.
- **The staging-identity trap is still live** (observed, no loss): the
  first ad-hoc smoke compile landed on the non-canonical identity and
  produced a meaningless stream diff; the canonical-path controls
  (evaluator census/offcontrol) are the only comparisons that count.

## Migration recipe

The preference needs: a greedy coloring over an interference graph
(the hint is a candidate-order term, not a coalescing phase — no
copy-propagation machinery, no interference-graph surgery); branch
terminators carrying position-matched per-target args (the MIR
explicit-CFG form); a back-edge test (the reverse block-index order or
dominators); counters for fired/blocked/uncolored. The default flip
needs: the switch already inside the artifact identity (both
directions), the test expectations flipped with the default, and the
contract revision route (JSON + re-render + the checker's honest
status).

## Replay

```bash
set -a; . ./.env; set +a
# the paired contrast at the final tree (default = hint+rotation)
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_MIRPASS_PRED --switch-value off --steps paired \
  --out <dir>/eval      # default vs rotation-off, both criteria columns
# the preference's own off-control (vs the pre-change default artifact)
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_ARG_COALESCE --switch-value off --only attn \
  --steps census,offcontrol --baseline-program-S <pre-change program.S> \
  --out <dir>/eval
# the round's tests
python3 -B a100c/tests/test_arg_coalesce.py
python3 -B a100c/tests/test_mir_passes.py
```

Baseline root: 20ac647 (compiler code identical to b0b5b65). Candidate
root: this round's tree. Skill: develop-optimization-pass (loaded in
the working session, third round through it).
