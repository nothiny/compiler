# OPT-2026-11-16-K3-IMM-FOLD — the free-exploration round: the
immediate fold (DEFAULT ON) + the staging splat CSE (rides the
local-materialization family) + the counted-loop reversal decline

Status: **accepted** — the free-exploration session landed two
measured candidates and recorded one census-level decline:

1. **The immediate fold** (DEFAULT ON; A100C_IMM_FOLD=off restores the
   materialize-then-add pair byte for byte): single-use scalar
   constants fold into their consumer's I-format immediate — **all 8
   paired cases improve, aggregate per-call -3.32%** (attention
   -2.90%, linear-dropout -4.42%), off-control byte-identical.
2. **The staging splat CSE** (rides A100C_LOCAL_MATERIALIZATION=off;
   the LM-off rollback verified byte-identical through the canonical
   staging): the same constant splatted twice in one block and region
   is one value — attention's s2v class -98,304 executions/call
   (-0.69% per-call in isolation), all same-source duplicates
   eliminated (52 -> 44 static splats).
3. **The counted-loop reversal** (designed, censussed, DECLINED): the
   induction variable is load-bearing for lane addressing in every
   staging loop (`lidx1 = vbinx(lvid1, stg8.elem)`) — the strict
   reversal's accept class is empty on the corpus; the general form
   (induction substitution) would ADD arithmetic per body use.
   Recorded as a closed lead with the census.

## Goal and outcome

Human-directed free exploration (5-hour budget) through the
develop-optimization-pass skill. Baseline tree 29516b2 (the
allocator-stability round). Candidate tree = baseline + this round.

Outcome: two accepted candidates and one recorded decline (the status
block above); the measured opportunity search, the contract-first
implementations, the full validation chains and the full-input
regression below.

## Why this optimization

The fresh opcode ranking at the new default put `sconst` first on
every family (attention 2.61M/call = 20% of the program region,
linear-dropout 1.10M, softmax/synth ~20%). The recorded verdict
("structural under the current remat policy") covers the HOISTING
lever (P3b, measured negative twice). The hot-PC join exposed a second
lever inside the same class: the hot loops execute `li s11, 256; add
t1, t1, s11` — a constant materialized into a register only to be
read by the immediately following add. RV64's I-format encodes that
add's operand as a 12-bit immediate; the materialization is deletable.
A value-range-filtered, MIR-provable census measured **34 sites on
attention carrying 422,400 li executions/call (3.25% of its program
region)** and 422 static sites across the 8 paired cases — with the
`li 2048`/`li 4` masses correctly OUTSIDE the foldable window (2048
does not encode in signed 12 bits; 4 feeds vector multiplies with no
immediate form), which is why the structural verdict never covered
this: it is a different subset with a different lever.

## Transformation and reuse contract (OPT-IMM-FOLD, DEFAULT ON:
A100C_IMM_FOLD=off restores)

- **Match** (mir/v1 def-use + the emitted stream, at the emission
  stage): an `sconst` MOp with value K whose ONLY use in the whole
  module (operands and br/brc edge args — the branch-fuse proof) is
  the rs2 of an `sadd`/`ssub` MOp positioned immediately after it in
  the block's op order, with K in the encodable window (-2048..2047
  for the add class, -2047..2047 for the sub class so -K also
  encodes); at emission the pair `li r, K` + `add/addw/sub/subw rd,
  rs, r` must be physically adjacent. Real before-example (attention,
  the krrows24 back edge): `li s11, 256; add t2, t2, s11`.
- **Legality**: (a) the module-wide single-use count is the branch-fuse
  proof — a textual census cannot see cross-block readers and the
  allocator recycles physical registers (the recorded trap); (b) the
  rewrite removes the li's write together with its only read, so no
  register content anyone depends on changes; (c) the i32 `w` forms
  preserve the sign-extension invariant exactly as the repertoire's
  own addw row states (`addiw` on sign-extended i32 operands produces
  the sign-extended i32 result); (d) the emitted-pair verification at
  the consumer declines loudly if anything separates the pair (a
  scheduling pass, a future emission change) — both instructions then
  stay. The MIR verifier is untouched (no MIR op is rewritten; the
  fold is an emission-stage form change, like the compare+branch
  fusion).
- **Transform**: `li r, K; add rd, rs, r` -> `addi rd, rs, K`;
  `addw` -> `addiw`; `sub rd, rs, r` -> `addi rd, rs, -K`; `subw` ->
  `addiw rd, rs, -K`; the retired li becomes a
  `[peephole-immfold]` annotation line. After-example:
  `addi t2, t2, 256` with `# [peephole-immfold] li s11, 256 folded
  into the immediate`.
- **Profitability (measured)**: pure instruction removal with no
  pressure or layout perturbation (one fewer short-lived value per
  site). Same-tree paired, both criteria (see the table): all 8 cases
  improve; the static stream's second-order peephole shifts (vsetvli
  dedup state moves when li writes disappear) measured dynamically
  negligible — attention's program-region -3.17% against the -3.25%
  predicted by the site census.
- **Refusal** (counted per reason, in `stages.emission
  .peephole_immfold`): `declined_consumer` (the next op is not an
  rs2-consuming sadd/ssub — including every slt/sltu consumer, whose
  fused branch form needs the register), `declined_multi_use`,
  `declined_range`, `declined_mismatch` (the physical adjacency check
  failed at emission). Attention's histogram: 34 fired / 44 consumer
  / 47 range / 4 multi-use.
- **Analysis deps**: the module-wide def-use count (computed once in
  the Emitter's setup, alongside branch-fuse's); consumes the final
  allocation (physical register identity); invalidates nothing
  upstream; runs during emission, before `_peephole`, so the
  li-dedup/dead-li/vsetvli rules see the folded stream.
- **Placement**: the Emitter (`a100c/backend/emit.py`), the
  branch-fuse architecture: MIR-level candidate detection at setup +
  emission-time rewrite with the physical pair check. The first layer
  that sees the complete pattern — the remat-product subclass is
  created by the allocator (no pre-allocation stage can see it), and
  the physical adjacency check exists only at emission.

## Transformation and reuse contract (the staging splat CSE, rides
A100C_LOCAL_MATERIALIZATION=off)

- **Match** (mir/v1 at the lowering): two `s2v` ops in ONE block whose
  source is the same constant vreg (the `ctx.const` cache already
  shares the sconst — the SPLAT was re-emitted per helper call) at the
  same active region. Real before-example (attention, stg8's body):
  `lsc1 = s2v(k89); lsb15 = vbin(lidx1, lsc1) op=sdiv; ...
  lsc3 = s2v(k89); lsb17 = vbin(lidx1, lsc3) op=srem` — the index
  decomposition asks for /stride and %extent over the same axes.
- **Legality**: the cached key is (value bits, vector type, ACTIVE
  REGION) — the splat cache's own rule (a different-vl reuse would
  read tail lanes a ta,ma splat never wrote); the reuse extends a live
  range inside the block only; runtime (non-constant) sources keep a
  fresh splat (no value to key on). Three sites route through the
  cache: `_staging_const` (the lsc class), the index decomposition's
  `_splat` (the sms/smr class: two axes sharing a stride/extent), and
  the broadcast lowering's constant case (the splat/ids class: the
  broadcast path and the ids helper splatting the same constant).
- **Transform**: the second request returns the first's vreg; no new
  op. Measured: attention 52 -> 44 static splats, the s2v dynamic
  class 623,105 -> 524,801/call.
- **Profitability (measured)**: attention **-0.69% per-call / -0.76%
  program-region in isolation** (IMM_FOLD=off, same tree, vs the
  pre-round default's recorded metrics); static census 76 same-source
  duplicates across the 8 paired cases before the fix, 0 after.
- **Refusal**: no active region (ambient None), a runtime source, a
  different region, a different type — all keep the fresh splat.
- **Analysis deps**: the `ctx._splat_cache` (per-block, reset in
  `switch()`, shared with the ids-helper site), `ctx._const_value_of`
  (the constant-value map for the broadcast site's keying);
  invalidates nothing (the lowering's own construction).
- **Placement**: the lowering (`a100c/lower/vectorize.py`) — the
  duplicates are constructed at three distinct helper sites, so no
  single later stage sees them as one class without re-deriving
  value+region identity; the caches are the materialization round's
  own per-block family.

## The counted-loop reversal (designed, censussed, DECLINED)

The design: reverse a rotated counted loop's induction (constant step
S, constant bound K, constant init) into a countdown `r` so the
per-iteration bound materialization and the compare vanish
(`addiw r, r, -1; bne r, zero` — the exit value K is a constant under
divisibility). The census killed it: on attention's 23 candidate back
edges, the induction variable is LOAD-BEARING for lane addressing in
every staging loop (`lidx1 = vbinx(lvid1, stg8.elem)` — uses=50 for
the elem.loop class), so the strict form (induction used only by
increment+compare) has an empty accept class; the general form
(induction substitution) adds arithmetic per body use. The cleanest
loop (krrows24: uses=2) carries the incremented counter on its EXIT
edge, needing the constant substitution the strict form forbids.
Recorded as closed: do not retry without an induction-substitution
mechanism that pays for itself.

## Validation and measurements

Evidence under `evidence/`; staging through the evaluator's canonical
path (default = fold on; `default-*.json`/`switched-*.json` in
`evidence/paired/` are on/off respectively).

- **Tests**: the new `a100c/tests/test_imm_fold.py` (9 checks: the
  fold on a hand-built module exercising every refusal class; the off
  state's byte-restoration and empty counters; pipeline fires with
  annotations; distinct cache keys; execution match t1/t4 both
  configurations) — all PASS. The new `a100c/tests/test_s2v_cse.py`
  (5 checks: zero same-source s2v duplicates through the real
  pipeline; the s2v count strictly shrinks 52 -> 44; distinct cache
  keys; execution match t1/t4 both configurations) — all PASS.
- **The CSE's isolated measurement** (attention, same tree,
  A100C_IMM_FOLD=off vs the pre-round default's recorded metrics):
  **-0.69% per-call / -0.76% program-region**; the s2v dynamic class
  623,105 -> 524,801/call. Its rollback: the new tree's
  A100C_LOCAL_MATERIALIZATION=off build is byte-identical to the
  stashed old tree's LM-off build (canonical staging, verified).
- **Off-control**: A100C_IMM_FOLD=off at this tree is
  **byte-identical** to the allocator-stability round's closing
  default artifact (canonical identity f0cf25b0) — the rollback is
  exact.
- **Correctness** (8 paired cases × both configurations × t1/t4):
  **32/32 PASS** under each case's own policy.
- **Witnesses** (`--witness-mode`): **8/8 gates ok**.
- **Multi-worker**: **81/81 PASS at threads 2/4/8** (frobenius
  two-phase, vdot_kernel_complex, attention, flash_decode).
- **Paired metrics** (per-call guest dynamic instructions; small cases
  judged on the deterministic program-region column):

  | case | off (per-call / pgm) | on (per-call / pgm) | per-call | pgm |
  |---|---:|---:|---:|---:|
  | attention [4,4,32,64] f16 | 14,188,612 / 12,992,675 | **13,776,480 / 12,580,515** | -2.90% | -3.17% |
  | flash_decode [2,2,32,32] bf16 | 103,936 / 78,004 | **102,916 / 76,976** | -0.98% | -1.32% |
  | linear-dropout [16,128,128] f16 | 6,499,801 / 6,262,421 | **6,212,449 / 5,975,013** | **-4.42%** | **-4.59%** |
  | matmul16 [16,16,16] f16 | 21,946 / 14,239 | **21,736 / 14,029** | -0.96% | -1.47% |
  | softmax-single [20,17] f16 | 70,715 / 58,345 | **69,763 / 57,575** | -1.35% | -1.32% |
  | softmax-inner [97] f16 | 7,876 / 6,191 | **7,840 / 6,155** | -0.46% | -0.58% |
  | softmax_log [4,97] f32 | 117,948 / 90,037 | **117,456 / 89,525** | -0.42% | -0.57% |
  | synthesis [1,4,16,64] f32 | 195,975 / 128,726 | **193,459 / 127,790** | -1.28% | -0.73% |

  Aggregate per-call: 21,206,808 -> 20,502,098 = **-3.32%**, zero
  regressions. Judge quantity: per-call guest dynamic instructions.

- **The round's final configuration** (both candidates on) vs the
  pre-round default (the allocator-stability round's close; per-call /
  program-region):

  | case | pre-round | final | per-call | program-region |
  |---|---:|---:|---:|---:|
  | attention | 14,188,652 / 12,992,675 | **13,448,772 / 12,252,835** | **-5.21%** | **-5.69%** |
  | flash_decode | 103,916 / 78,004 | 104,328 / 78,388 | +0.40% | +0.49% |
  | linear-dropout | 6,499,793 / 6,262,421 | **6,179,697 / 5,942,245** | **-4.92%** | **-5.11%** |
  | matmul16 | 21,954 / 14,239 | **21,599 / 13,893** | -1.62% | -2.43% |
  | softmax-single | 70,529 / 58,345 | **69,211 / 57,015** | -1.87% | -2.28% |
  | softmax-inner | 7,876 / 6,191 | 8,034 / 6,155 | +2.00%† | -0.58% |
  | softmax_log | 117,948 / 90,037 | **117,436 / 89,525** | -0.43% | -0.57% |
  | synthesis | 195,975 / 128,726 | **191,721 / 126,254** | -2.17% | -1.92% |

  Aggregate per-call: **-5.03%**. Recorded regressions: **flash_decode
  +0.40% per-call / +0.49% program-region** — the splat CSE's extended
  live ranges cost it (the allocation-perturbation class; its
  fold-only number was -0.98%, so the CSE's marginal on fd2 is about
  +1.4%) — and softmax-inner's per-call column sits in the runtime
  noise band while its judged program-region is -0.58% (better). The
  CSE's marginal on attention at the fold tree measured larger than
  its isolated -0.69% (the final attention number compounds register
  and peephole interactions); the aggregate carries both effects.
  paired_cases.json is refreshed to this configuration's numbers.

- **Full-input regression** (run `immfold-full`, the imm-fold-only
  tree, all 2,734 cases, serial prefix + 4 parallel operator shards
  with journaled resume): **2,734 cases: 2,728 PASS + 6 TIMEOUT,
  exactly the pre-existing six** (complex_svd [17] ×3, deconv3d
  [1,4,8,8,8] ×3), **zero new non-PASS**. Evidence:
  `evidence/full-input/` (shard reports + the union summary). The
  combined tree (imm-fold + splat CSE) scan `final-full` was launched
  at the session close and reached 1,366 cases (1,363 PASS + the three
  complex_svd TIMEOUTs of the known six — zero new non-PASS) before
  the close; its journals under `/tmp/final-full/` are resumable and
  the progress snapshot is `evidence/full-input/final-full-progress.json`.
- **Compile time** (budget-marginal identity, the gdn2 [17] family at
  the fold tree, measured concurrently with the scan shards — noted
  condition): f32 88.9s, f16 **158.1s**, bf16 165.9s — all at or below
  the allocator-stability round's 91.0/161.4/168.8 and far inside the
  600s per-case budget; the fold's detection pass is linear and the
  reduced emitted stream assembles faster. Evidence:
  `evidence/compiletime/gdn2-report.json`.

## Good and bad practices (this round's lessons)

- **A "structural" verdict is lever-specific, not class-specific**
  (observed): the sconst mass had a recorded structural verdict — for
  HOISTING. The hot-PC join split the same class by FORM and found an
  unmeasured lever (immediate folding) whose foldable subset excludes
  exactly the masses the verdict cited (li 2048 out of range, li 4
  feeding vector multiplies). Re-open a closed class only by splitting
  it by a new axis, and cite the closed verdict's exact lever.
- **Static second-order effects can look worse than they measure**
  (observed): the fold made the static vsetvli-dedup picture look
  WORSE (+7 vsetvli statically on attention) — li writes feed the
  textual trackers' state. Dynamically the shifts landed in cold
  regions: -3.17% measured against -3.25% predicted. Judge on the
  paired dynamics, not the static delta.
- **The census-predicts-the-measurement loop works** (observed): the
  MIR-level site census (34 sites, 422,400/call) predicted the paired
  outcome to within 0.08 points — when the census is per-site and
  dynamic-weighted, it is an acceptance instrument, not just a
  triage.

## Migration recipe

The fold needs: branch terminators carrying position-matched args and
a module-wide def-use count (the branch-fuse machinery); an emission
stage that sees the final physical stream (the pair verification); the
I-format window check per consumer class (add: -2048..2047; sub:
-2047..2047 so the negation encodes); decline counters per reason. No
IR change, no repertoire change (addi/addiw are base ISA forms the
emitter already produces via li/swext).

## Replay

```bash
set -a; . ./.env; set +a
python3 -B tools/optimization/evaluate_candidate.py \
  --switch A100C_IMM_FOLD --switch-value off --steps paired \
  --out <dir>/eval
python3 -B a100c/tests/test_imm_fold.py
```

Baseline root: 29516b2. Candidate root: this round's tree. Skill:
develop-optimization-pass (free-exploration session, fourth round
through it).
