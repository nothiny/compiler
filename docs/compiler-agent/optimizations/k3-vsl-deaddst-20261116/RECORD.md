# OPT-2026-11-16-K3-VSL-DEADDST — the dead-vl exact-dedup widening

Campaign round 1 (CAMPAIGN-20261116). Status: ACCEPTED (default on;
A100C_VSL_DEADDST=off restores byte-identically, off-control verified
against the pre-change attention artifact).

## Goal

The staging loops' per-iteration region-setter churn: the emitter's exact
vsetvli dedup declines a redundant setter when the two setters' vl-result
DESTINATION registers differ, even when both vl results are dead — the
allocator's free choice of a fresh dead dst per setter blocks a removal
whose only observable effect would have been the dead write. The census
(found in `evidence/census.md`, this round): **21 sites, 432,128 dynamic
instructions/call = 3.21% of attention [4,4,32,64] f16's per-call total**,
all inside the staging loops (chunk18 196,608; chunk9 163,840; chunk20/22
32,768 each). The vec-config category on attention is 2.40M/call (17.9%);

## Why now (selection evidence)

- The declined-weight backlog is dry (imm-fold 3,495/call ≈ 0.02%,
  branch-fuse 0 — campaign entry census, `../campaign-20261116/dw/`).
- LEADS OPEN #1 (VSETVLI-REGION-DANCE) is design-class; this round takes
  the NON-design slice of the same mass (the region churn that is visible
  and removable at the emitter without touching the
  regions-do-not-cross-blocks invariant).
- The pattern was invisible to the previous rounds because the superseded
  peephole only removes ADJACENT setter pairs; the exact dedup requires
  dst equality; and the x0-dst rewrite (which would canonicalize dsts) is
  a CLOSED direction (SIGSEGV class, mechanism unlocated — see the
  differentiation note in the contract below).

## Transformation and reuse contract (the seven fields)

1. **Match pattern** — representation: the emitted stream, post-allocation
   (the `_peephole` vsetvli handler in `a100c/backend/emit.py`). A
   `vsetvli dst, src, eSEW, mLMUL, POLICY` where (src, SEW, LMUL, POLICY)
   equals the peephole-tracked active region's config, `src` is unwritten
   since that region was established, `dst` is not x0/zero and differs
   from the previous setter's vl-result register, and `dst` is textually
   dead (unread in the remaining block before any overwrite). Real
   before-example (attention [4,4,32,64] f16, `.Lchunk22_body`):
   `vsetvli s1, x0, e32, m1, ta,ma  # [op1233]` standing after
   `vsetvli a2, x0, e32, m1, ta,ma  # [op1222]` (dsts s1 vs a2; both
   vl results MIR-dead: tsr16/slr21 have no MIR readers; both physical
   dsts textually dead).
2. **Legality conditions** — (a) region redundancy: the vector state
   requested is already exactly active (proof: the peephole's vstate
   tracker, the same mechanism the existing exact dedup uses); (b) the
   AVL source register is unwritten since (src not in written_since_v;
   x0 trivially); (c) the dst write is unobservable:
   `_setter_dst_is_dead` — the paranoid textual dst-reader scan (every
   occurrence checked, the avl-read-before-dst-write order checked
   first, stores read all operands, GPR reads inside vector operands
   count, block boundaries stop conservatively) — the SAME proof the
   superseded-setter removal uses for the same removal outcome;
   (d) no register is rewritten (unlike the closed x0-AVL x0-dst
   DIRECTION, which rewrote a live-ish dst and whose SIGSEGV class was
   never root-caused, this rule removes the setter whole and only under
   the config-redundancy condition — strictly more conservative than the
   superseded removal that already fires on x0-AVL setters).
3. **Transform** — the matched line becomes an annotated comment
   `[peephole-vsetvli-dd]` preserving the op index (traceability),
   exactly like the existing dedup annotations. After-example:
   `    # [peephole-vsetvli-dd] [op1233] attention...py:53:18`.
4. **Profitability** — pure removal of one instruction per dynamic
   execution of the site; no allocation, layout or cache-identity effect
   (post-allocation, textual). Census prediction: attention
   **-432,128/call = -3.21%**; the paired step calibrates the prediction
   per case (the census-predicts-measurement discipline, error bar
   target ≤ ~0.5 points). Compile-time: the dead-scan runs only on
   config-matched candidates (21 on attention; rare by construction),
   O(remaining block) each — bounded far below the branch-fuse
   O(branches×lines) precedent; the heaviest-identity cold compile
   (gdn2 [17] f16, 158.1s at HEAD) is re-measured and must stay inside
   the load-noise band (same object 158-176s).
5. **Refusal conditions** — all observable: (i) dst read anywhere in the
   remaining block before overwrite (live vl result — the common case);
   (ii) AVL source written since the active region; (iii) any
   label/branch/untrackable setter between (vstate reset); (iv) the
   switch is off (A100C_VSL_DEADDST=off restores the pre-round stream
   byte-identically). A declined counter (dedup candidates blocked only
   by the dst) plus the fired counter are recorded in the artifact's
   peephole header comment.
6. **Analysis dependencies** — consumes the final emitted stream
   post-allocation (the vstate/li_state trackers); invalidates nothing
   upstream; single-pass (the compile-time precedent). Removing the
   setter also removes its dst WRITE, so the li-dedup state for dst
   correctly stays valid across the removal (the same handling as the
   existing dedup path).
7. **Placement** — the emitter peephole's exact-dedup arm: the first
   position that can see the pattern (the vl results are MIR-dead
   already, but the PHYSICAL dst's death is created by allocation and
   only provable on the final stream). Switches sharing the emitter
   layer: A100C_BRANCH_FUSE, A100C_EDGE_RELOAD, A100C_IMM_FOLD (peephole
   order interactions measured via the evaluator's offcontrol + a
   spot-check config); the x0-dst rewrite (register-avl) fires BEFORE
   this arm and is unaffected (its dst becomes x0 and the old path
   applies). The rule rides its own switch `A100C_VSL_DEADDST=off`
   (restores the dst-equality-only dedup byte-identically).

   DIFFERENTIATION from the closed x0-AVL x0-dst direction (the
   SIGSEGV class, mechanism unlocated): that direction REWROTE a
   setter's dst to x0 (keeping the setter, discarding the write) and
   was measured broken in 4-of-60 subsets with zero benefit. This
   rule REMOVES a config-redundant setter whole, only when the vl
   result is MIR-dead module-wide — strictly more conservative than
   the shipped superseded-setter removal (which removes x0-AVL
   setters on the weaker textual adjacency proof), with no dst
   rewrite anywhere.

## Validation plan

Evaluator chain (`tools/optimization/evaluate_candidate.py --switch
A100C_VSL_DEADDST`): census (fired/declined + compile-time), offcontrol
(byte-identity vs the pre-change artifact), correctness
(execute-and-compare under each case's policy, t1/t4), witnesses
(--witness-mode), paired (per-call AND program-region marginals vs the
closing baselines). Tier A additions: the round's test module; the
census-affected family scan (attention + the staging-heavy families);
multi-worker spot checks. Tier B: the diff set (this rule changes any
artifact whose stream contains a dead-dst redundant setter — the
attention/staging families primarily). Tier C: owed by the campaign's
closing round on the combined tree (amortization ledger, recorded).

## Outcome

**ACCEPTED, default on** (`A100C_VSL_DEADDST=off` restores the
dst-equality-only dedup; the off-control against the pre-change
attention artifact is byte-IDENTICAL).

- **Paired marginals (default vs switched, same tree)** — all 8 cases
  improve, zero regressions:
  attention **-3.20%/-3.51%** (per-call/program-region), sm17
  -2.40%/-2.90%, sm97 -1.88%/-2.15%, fd2 -1.28%/-1.70%, synth
  -0.83%/-1.26%, matmul16 -0.78%/-1.15%, softmax -0.76%/-1.00%,
  lindrop -0.89%/-0.92%. **Aggregate -2.44% per-call / -2.64%
  program-region** (baselines refreshed in
  `tools/optimization/paired_cases.json`).
- **Census calibration**: predicted -3.21% per-call on attention
  (432,128/call over 21 sites); measured -3.198% — **0.01 points**.
  The accept class is corpus-wide (stream fires on every paired case:
  lindrop 93 sites, fd2 41, sm17 26, attn/matmul16 21, sm97/synth 16,
  softmax 7).
- **Correctness**: 32/32 (8 cases x 2 configs x t1/t4), each under its
  own case policy; the round's test module
  `a100c/tests/test_vsl_deaddst.py` 8/8 (unit fire/refusal/off +
  pipeline fires + execution t1/t4 both configs).
- **Witnesses**: 8/8 with `--witness-mode` (no-name-dispatch witness
  exits nonzero = caught; numeric-policy, stage-barriers witnesses
  nonzero = caught; masked-tails witness exits 0 as required).
- **Off-control**: byte-identical vs the pre-change artifact
  (`evidence/baseline-attn-program.S`), including the two-li residue
  note below.
- **Compile time**: the heaviest identity gdn2 inter_solve_fused [17]
  f16 cold compile+stage **147.4s** (the recorded band 158.1-176s at
  the fold tree; the dead-set computation is one module-wide def-use
  walk — no measurable cost).
- **Tier A**: attention family scan (11 operators) + multi-worker
  spot checks (attention/flash_decode/frobenius-two-phase/
  vdot_kernel_complex at threads 2/4/8) — see `evidence/tier-a-scans.log`
  and the reports under `evidence/family-attention/`,
  `evidence/multiworker/`.
- **Full-input**: **DEFERRED to the campaign's closing combined-tree
  run** (the amortization ledger; the loop-materialization precedent
  now a recorded rule): this round ships a default-configuration
  change whose diff set is corpus-wide (every paired case fired), so
  the incremental tier degenerates to the full run — one journaled
  run on the final campaign tree clears this round and any later
  default-changing round of the batch.

### The two-li residue (recorded, observable)

Removing a setter also removes its dst WRITE, so the kept-setter
path's dead-li walk-back (which removed a `li dst, imm` immediately
above an x0-AVL setter it was going to overwrite) no longer fires for
the two attention sites where the setter was the li's only killer:
`li t5, 32` / `li t2, 32` survive as dead AVL consts (their sole MIR
consumer was the removed setter's avl operand, already emitted in the
x0-AVL form). The textual dead-li2 scan declines them because the
physical register is recycled by later values in the block — the same
class of textual-proof conservatism the branch-fuse round recorded.
Net effect is inside the measured marginals above (attention -3.20%
net, not -3.21%+2-li). A future round could retire them with the same
MIR def-use channel (the sconst whose sole use is a removed setter's
avl) — a widening of THIS rule, not a new one.

### Practices (what this round taught)

- The dual `emit_assembly` call site (`a100c/driver.py` AND
  `a100c/factory.py` — the scan path uses the FACTORY one) is a
  switch-plumbing trap: the first census run showed "identical
  streams" because the factory call silently used the default. Any
  new emitter switch must be plumbed into BOTH sites; the evaluator's
  identity gate (key changes) does NOT catch a flag that only the
  factory path drops, because the identity comes from options, not
  from the emitter call. (Added to the repo-interfaces entry-point
  note by this round's commit.)
- The dead-vl dst proof needed the MIR def-use, not the textual
  dst-reader scan: the scan stops conservatively at the loop back
  edge, and every hot staging-loop site sits exactly there. The
  branch-fuse lesson ("use the representation's exact def-use when
  the allocator recycles physical registers") extends to REMOVAL
  proofs, not just rewrites.
- The region-churn mass splits cleanly by proof mechanism: the
  adjacent-setter class was already dead (the superseded peephole),
  the dst-equality class was already dead (the exact dedup), and the
  remaining dead-dst-different-register class needed exactly one new
  proof (MIR-dead vl) — the census that separated them (432k/call)
  predicted the paired outcome to 0.01 points.

## Migration recipe

To port this rule to another compiler revision: keep the exact-dedup
arm's config-redundancy and avl-source conditions unchanged; add the
MIR-dead-vl disjunct (a module-wide def-use count over operands and
br/brc edge args, keyed by the op index that reaches the emitted
line's annotation); plumb the switch through EVERY emit_assembly call
site; count the fires separately from the legacy dedup so the two-li
residue class stays measurable.
