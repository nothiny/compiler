# OPT-2026-11-16-K3-LOOP-SLOT-PROMOTE — loop-invariant record-base slot promotion

Campaign round 2 (CAMPAIGN-20261116). Status: IN PROGRESS.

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

(to be filled at round close)
