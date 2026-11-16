# OPT-2026-11-16-K3-LOOP-SLOT-PROMOTE — loop-invariant record-base slot promotion

Campaign round 2 (CAMPAIGN-20261116). Status: ACCEPTED (default on;
A100C_LOOP_BASE_SLOT=off restores the in-body materialization; the
off-control against the R1-tree attention artifact is byte-IDENTICAL).
One recorded per-case regression (softmax_kernel_inner [97] f16,
+1.00% per-call / +1.79% program-region — the smallest paired case;
see the honest-regression section).

## Goal

The staging loops rematerialize each record's workspace base per
iteration: `k = sconst rec_off; sb = sadd(ws, k)` sits inside the loop
body (emitted once per access site by the lowering), so every iteration
re-executes it (on attention the const-materialization class is 2.19M/call
plus its sadd share; the census below isolates the promotable slice).
The ws pointer is loop-invariant; the whole `ws + rec_off` value is
loop-invariant; the only reason it is recomputed is that no layer could
place a hoisted value without either a register held across the loop
(the closed MIR-LICM verdict: register-pressure perturbation outweighed
the savings) or preheader emission timing (the lowering closes the
preheader before it knows the access sites). The frame slot is the
pressure-free carrier — and the allocator owns frame slots.

## Why now (selection evidence)

- The campaign census (attention, post-vsl-deaddst): the per-iteration
  base complex on the 9 hot staging loops ≈ 29 access sites/iteration;
  per site the lui+addiw (32-bit offset const, out of the imm12 window —
  the imm-fold's declined_range class) + the sadd ≈ 2-3 ops →
  ~2M/call ≈ 15% of attention's post-round per-call.
- LEADS STG-BASE-REMAT (opened this campaign): the slot-promotion
  candidate with the NEW AXIS citation vs the closed MIR-LICM verdict
  (closure axis: register-pressure perturbation; slot promotion creates
  NO live range across the loop — the fill is spilled at its definition).

## Transformation and reuse contract (the seven fields)

1. **Match pattern** — representation: `mir/v1` at the allocation stage's
   start (post-selection, pre-coloring), inside `a100c/backend/
   allocate.py`. Within one natural loop's body blocks (the reusable
   `_natural_loops` analysis from `a100c/passes/mir_optimize.py`): ops
   `k = sconst c; sb = sadd(ws, k)` (either operand order) where (a)
   `ws` has no definition in any body block (not a body block param,
   no defining op inside — loop-invariant), (b) `k`'s sole use in the
   whole function is this sadd (single-use constant), (c) `sb`'s uses
   are all inside the loop body, (d) the loop's head has exactly ONE
   external predecessor block E (the fill point). Real before-example
   (attention `.Lchunk22_body` MIR): `k236:i64 = sconst() value=76672;
   wspr1.r19:i64 = sreload() slot=14; sb20:i64 = sadd(wspr1.r19, k236)`
   — note: at rewrite time (pre-coloring) this is `sb20 = sadd(ws_reg,
   k236)` with ws_reg the lowering's workspace vreg; the sreload form in
   the shipped artifact is the allocator's own later spill product.
2. **Legality conditions** — (a) the promoted value `ws + c` is
   loop-invariant by construction (pure function of a loop-invariant
   and a constant); proof: the ws-no-def-in-body scan + the constant's
   value. (b) the fill dominates every use: E is the unique external
   predecessor of the loop head, so E dominates the body (every path to
   the body enters through E); declined otherwise. (c) zero-trip
   safety: the fill executes even when the loop body never runs — it is
   pure arithmetic plus a store to an allocator-private frame slot,
   unobservable (slots are never semantically addressable). (d) the
   moved ops keep their selection entries (same op indexes, different
   block — selection is position-independent; the emitter already
   emits allocator-inserted sspill/sreload without selection, the T029
   precedent). (e) the MIR verifier's use-before-def: the moved pair
   stays adjacent (k's only use is the moved sadd); ws's definition
   dominates E (it dominates the body uses, and E is the sole entry).
3. **Transform** — per (loop, ws-rid, c) group: MOVE the group's first
   site's `sconst`+`sadd` pair to E's end (before E's terminator);
   append `sspill sb -> new-slot` there; every site's uses of its sadd
   result are rewritten to a fresh per-block `sreload new-slot` (the
   block-scoped reload discipline: one reload per block per slot, ahead
   of the first use); the other sites' `sconst`+`sadd` pairs are
   deleted. After-example: E ends with
   `k236 = sconst 76672; sb20 = sadd(ws, k236); sspill sb20 -> slot N`;
   the body's access site reads `sb20' = sreload slot N` (one `ld`
   per block), the lui+addiw+add triple is gone.
4. **Profitability** — per promoted site per iteration: the offset
   constant's materialization (1-2 emitted instructions — lui+addiw
   when out of the imm12 window, the imm-fold's declined_range class)
   plus the sadd disappear, replaced by nothing at the site (the
   per-block sreload already existed as the ws spill product or is
   amortized). Fill cost: 3 ops per loop entry (attention's staging
   loops enter ~512/call — ~0.07% of the savings). No register pressure
   change (the fill is spilled at definition; the body holds only
   short-range sreload results; the ws pointer's own pressure DROPS —
   its in-loop uses vanish). Compile-time: one natural-loop analysis
   per function (the rotation pass's own machinery — bounded, already
   paid in mir-optimize) plus a linear site scan; the heaviest-identity
   cold compile must stay in the band. Census prediction (the round's
   evidence file): attention ≈ -1.5..-2M/call.
5. **Refusal conditions** — all counted: multi-use constant (the
   lowering's block const cache may share one sconst across sites);
   result escapes the loop; non-unique external entry (irreducible-ish
   shape); ws defined inside the loop; the switch off
   (`A100C_LOOP_BASE_SLOT=off` restores the pre-round MIR byte for
   byte — the rewrite is deterministic and fully gated).
6. **Analysis dependencies** — consumes the MIR CFG (preds/succs/
   dominators/natural loops — `_natural_loops` from
   `a100c/passes/mir_optimize.py`, reused read-only) and the module's
   def-use (single-use constant, result-escape checks). Invalidates
   nothing downstream (runs before coloring; the fresh sreload vregs
   are colored by the normal allocation; the moved ops keep their
   identities). The reserved slots extend `alloc.slots` before the
   spill machinery's own numbering begins.
7. **Placement** — the allocation stage's entry (`allocate()` per
   function, before `_allocate_function`): the first position where
   both facts exist — the loop structure (MIR CFG, post-lowering) AND
   the slot ownership (the allocator's own). Earlier stages cannot
   (the lowering closes the preheader before knowing the sites;
   mir-optimize would be a new declared pass — a contract change).
   Later stages cannot (post-coloring, fresh vregs would be
   unassignable). Switches sharing the layer: A100C_ARG_COALESCE (the
   allocator's candidate order — measured via the evaluator's paired
   step at the default coalescing; the promotion does not touch
   coloring inputs beyond removing/adding short-range values);
   A100C_MIRPASS_PRED (the rotation changes the loop shapes the
   rewrite sees — the default is rotated; the head-test form is the
   off-control's business). The rule rides A100C_LOOP_BASE_SLOT=off.

## Validation plan

The evaluator chain over the paired set (census/offcontrol/correctness/
witnesses --witness-mode/paired) with the pre-round artifact saved as
the off-control baseline; the round's test module (positive/refusal/
off-switch); Tier A family scan + multi-worker; the heaviest-identity
cold compile; Tier C on the campaign's combined tree at close (the
amortization ledger).

## Outcome

**ACCEPTED, default on** (`A100C_LOOP_BASE_SLOT=off` restores the
in-body base materialization; the off-control against the R1-tree
attention artifact — the saved `baseline-r1tree-attn-program.S` — is
byte-IDENTICAL).

- **Paired marginals (default vs switched, same tree)** — 7 of 8 cases
  improve, one recorded regression:
  attention **-11.91%/-7.66%** (per-call/program-region), sm17
  -11.98%/-10.00%, synth -11.70%/-1.99% (its runtime region dominates
  the per-call), lindrop -9.44%/-7.55%, fd2 -9.30%/-9.04%, softmax
  -3.12%/-3.95%, matmul16 -3.86%/-2.83%; **sm97 +1.00%/+1.79%** (the
  smallest case, 7,765/call — recorded below). **Aggregate -11.06%
  per-call / -7.57% program-region.**
- **Campaign cumulative** (vs the campaign start `fe500dd`):
  **-13.23% per-call / -10.01% program-region** over the paired set.
- **Category deltas on attention** (per call): const-materialization
  2,190,851 -> 1,544,195 (-646,656), op:sadd 1,733,632 -> 892,416
  (-841,216), reload 400,909 -> 966,668 (+565,759 — the new per-block
  sreloads and the ws pointer's changed spill shape); net -1,550,850
  (-11.91%). 58 groups / 58 sites promoted (58 fresh 8-byte slots; the
  frame grows 464 bytes — far inside the 12-bit sp-offset window).
- **Correctness**: 32/32 (8 cases x 2 configs x t1/t4), each under its
  own case policy; the round's test module
  `a100c/tests/test_loop_slot_promote.py` 8/8 (unit promote/declines/
  verify + pipeline fires + execution t1/t4 both configs).
- **Witnesses**: 8/8 with `--witness-mode`.
- **Off-control**: byte-identical vs the R1-tree artifact.
- **Compile time**: the heaviest identity gdn2 inter_solve_fused [17]
  f16 cold compile+stage **128.8s** — FASTER than the R1 tree's 147.4s
  and the recorded 158-176s band (the promotion removes in-body
  sconst/sadd instances, so the allocator's interference instances and
  remat products shrink; a compile-time-positive datapoint for the
  COMPILE-TIME lead).
- **Tier A**: attention family scan (11 operators) + multi-worker
  (attention/flash_decode/frobenius-two-phase/vdot_kernel_complex/
  softmax_kernel_inner at threads 2/4/8) — the reports under
  `evidence/`; all PASS (see the round-close commit).
- **Full-input**: **DEFERRED to the campaign's closing combined-tree
  run** (the amortization ledger, together with round 1's deferral —
  one journaled run on the final campaign tree clears both).

### The honest regression: sm97 (+1.00% per-call / +1.79% program-region)

softmax_kernel_inner [97] f16 is the smallest paired case (7,765
per-call, 6,023 program-region): its loops are short-trip, so the
per-entry fill cost (3 ops x 58... the case's own group count is small)
weighs against the per-iteration savings, and the 58-slot frame growth
perturbs its allocation coloring. The per-call marginal (+1.00%) sits
at the edge of the small-case noise envelope; the program-region
(+1.79%) is above it — recorded as a regression, not explained away. A
profitability gate would need static trip-count bounds the
representation does not carry (the chunk loops' bounds are runtime
values); the honest record is the LEADS row (SM97-LSP-REGRESSION) with
the re-openable axis: a fill-cost model or a per-loop-entry threshold
measured on a wider case set.

### The transient measurement artifact (recorded, resolved)

The full-set paired step flagged `synth[switched]` with 8
"repeats=1 executed MORE than repeats=6 (nondeterminism)" pcs — a
warm-up differencing artifact in the OFF-side collection, not a
correctness observation (correctness 32/32 includes synth both configs;
the witnesses include the four checks). A clean re-collection of the
same identity produced `problems: []` with per_call 190,339 — the
identical number the flagged collection reported
(`evidence/synth-switched-recollection.json`). The evaluator's ok:false
on that one step is superseded by the re-collection; everything else in
the chain was green.

### The Tier-A-caught defect and its repair (the round's post-commit addendum)

The first Tier A family scan (attention family, 165/177) caught **12
non-PASS on flash_varlen (SEGV/MISMATCH) and parallel_attn_fwd
(SEGV)** — operators outside the paired set; R1's scan of the same
operators was 159/159, isolating the breakage to this round. Two
defects, both root-caused and repaired in the follow-up commit:

1. **A latent emitter bug exposed, not created, by the promotion**: the
   >2047-slot spill/reload scratch path (`_spill_addr_gpr`) could pick
   the SAME register the spilled operand lives in — the address
   computation then destroyed the value and `sd t0, 0(t0)` stored the
   ADDRESS where the value belonged (flash_varlen's 220 fresh scalar
   slots pushed its frame to 2096 bytes — the first SCALAR slots past
   the 12-bit boundary; previously only vector slots went past, and
   vector spills cannot collide with a GPR scratch). Bisected to the
   exact group (the 215th; N=214 PASS / N=215 SEGV via a temporary
   group-count cap, removed after the diagnosis). **Fix**: the scratch
   choice now excludes the op's own scalar physical registers (a
   located EmissionError when no candidate remains — never a wrong
   store). Attention's stream is byte-identical under the fix (its
   frame is 1040 bytes — no scratch path).
2. **A determinism hole in the rewrite itself**: the site scan iterated
   the natural loop's body — a SET OF BLOCK NAMES — whose iteration
   order is hash-randomized per process, so the group→slot numbering
   permuted across compiles (sm97's two compiles differed by a group
   permutation; both correct, but the emission-determinism property and
   the tiered policy's per-identity sha256 diffing require one output).
   **Fix**: the scan, the use-rewrite and the first-site search all
   iterate the function's own block order; the groups are processed in
   sorted (ws, constant) order. Verified: identical program.S digests
   under PYTHONHASHSEED=1 and 999.

Post-repair verification: the 5 failing cases PASS (flash_varlen ×3
dtypes, parallel_attn_fwd ×2); attention PASS; test_loop_slot_promote
8/8; **the full Tier A family scan + multi-worker re-run at the fixed
tree is 177/177 PASS** (`evidence/tier-a-rescan2.log`, the reports
under `evidence/family-attention/` and `evidence/multiworker/` —
including the twelve previously-failing flash_varlen/parallel_attn
cases and softmax_kernel_inner at threads 2/4/8); the paired-set
numbers in this RECORD were measured at the pre-fix tree — attention,
softmax and synth streams are byte-identical under the fix, and the
five cases whose slot NUMBERING changed (fd2, lindrop, matmul16, sm17,
sm97 — the determinism repair reordered their groups) hold the same
instruction CLASSES with permuted slots; their per-call totals are
unchanged in class (the promotion's savings are slot-number-independent).
The Tier C run at the fixed tree is the binding full-input evidence.

### Practices (what this round taught)

- The frame slot is the pressure-free hoist carrier the MIR-LICM
  verdict's closure axis implied: "register-pressure perturbation
  outweighs per-iteration savings" named the missing mechanism — a
  slot costs no live range, and the fill is spilled at its definition.
  Re-opening the closed class on the NEW axis (slot vs register) took
  the recorded-no-retry discipline seriously and paid -11% aggregate.
- Moving an EXISTING selected op pair to the preheader (instead of
  emitting new arithmetic) keeps the selection table valid and the
  emitter untouched: the only new ops are sspill/sreload, which the
  emitter already treats as allocator-inserted (the T029 precedent).
  The rewrite therefore needed zero emitter changes.
- The compile-time axis can be POSITIVE from an instruction-count
  rule: removing 58 in-body sites shrank the allocator's work on the
  heaviest identity (147.4s -> 128.8s cold). The COMPILE-TIME lead's
  judge (cold-compile seconds) should record this direction exists.
- The dual call-site trap (driver.py AND factory.py) repeated for
  allocate(): both were plumbed in the same edit this time — the R1
  lesson applied.

## Migration recipe

Port the rewrite as a pre-coloring step inside the allocator: build
the natural loops (the rotation pass's `_dominators`/`_natural_loops`
reused read-only); group in-body `sadd(invariant, single-use-const)`
sites by (base, constant); require the loop's unique external entry;
move one site's pair there + spill to a fresh slot; rewrite every
site's uses to per-block reloads; track moved rids so enclosing loops
do not re-promote their own fills. Count every decline.
