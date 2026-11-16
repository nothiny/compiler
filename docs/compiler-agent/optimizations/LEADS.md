# Leads: open and closed optimization directions

One row per lead. Status changes happen ONLY here — the case library keeps
technique distillations and points here; round RECORDs link their rows.
A non-OPEN row must carry its **closure axis** (the exact axis the negative
result closes: mechanism, layer, lever, form, judging metric); reopening
requires splitting on a NEW axis and citing the closed verdict's exact
lever — never an unchanged retry.

Status vocabulary: `OPEN` / `CLOSED` (a round disposed of it) / `RESOLVED`
(it was not a defect) / `SPLIT` (one axis closed, another opened) /
`DECLINED` (the refusal is measured-correct).

| id | lead | status | closure axis / note | record |
|---|---|---|---|---|
| ALLOC-STABILITY | allocator stability under CFG-shape changes | CLOSED 2026-11-16 | candidate-order freedom, NOT interference (a branch arg and its position-matched target param carry no interference edge) — the arg↔param coalescing preference landed default-on; residue: chunk9/18 ~1 mv/iter, measured declined-blocked traffic | k3-allocator-stability-20261116/RECORD.md |
| VSETVLI-REGION-DANCE | the vsetvli staging region dance (~2.40M/call on attention) | **OPEN — priority #1** | blocked by the regions-do-not-cross-blocks MIR invariant; candidates: region-scheduler restructure or staging round-trip elimination; design-class, no implementation evidence yet. PARTIAL: the NON-design slice (config-redundant setters with dead vl dsts) was taken by the vsl-deaddst round (-432k/call on attention, all 8 paired cases, aggregate -2.44%/-2.64%) — the remaining dance is the genuine cross-block/alternation mass (~1.97M on attention post-round) | design-retrospectives/cross-round-retrospective-20261116.md; k3-loop-rotation-20261116/RECORD.md; k3-vsl-deaddst-20261116/RECORD.md |
| STG-BASE-REMAT | the per-iteration loop-invariant record-base materialization (sconst+sreload+sadd triples inside staging loop bodies; the const-materialization class 2.19M/call on attention plus its sadd share) | **OPEN (campaign round-2 target)** | the slot-promotion candidate: pre-allocation rewrite inside the allocator — per natural loop with a unique preheader, promote in-body `sadd(ws-invariant, sconst)` sites to preheader-filled frame slots (the fill's fresh vregs are colored by the normal allocation); pressure-free by construction (slots, not registers) — the NEW AXIS vs the closed MIR-LICM verdict (its closure axis was register-pressure perturbation; slot promotion touches no live range) | k3-vsl-deaddst-20261116/RECORD.md (the campaign census sections); CAMPAIGN-20261116.md |
| COMPILE-TIME | the 600s per-case budget sits on the heavy identities' compile time (gdn2-class cold compile 158-176s; the six pre-existing TIMEOUTs are compile-budget cases) | **OPEN — priority #2** | a compile-time round's off-control is byte-identical artifacts (program.S + operator_exec), under which the existing full-input execution evidence stays bound; judge = cold-compile seconds on the heavy trio (gdn2 [17] f16, complex_svd [17], deconv3d) with a declared machine-load noise rule (same object measured 158-176s) | this lead's framing 2026-11-16; the verify_module and O(branches×lines) lessons in the loop-rotation / branch-fuse RECORDs |
| FD2-SPLAT-REGRESSION | flash_decode +0.49% program-region from the splat CSE's extended live ranges | OPEN (small) | allocation-perturbation class; honest recorded regression | k3-loop-materialization-20261114/RECORD.md (free-exploration sections) |
| SCONST-MASS | the structural sconst mass | SPLIT 2026-11-16 | hoisting axis CLOSED (P3b net negative twice); form axis OPENED by the immediate fold (-3.32%); the li 2048 loop-bound and li 4 esz-scale masses remain structural under the current remat policy | k3-loop-materialization-20261114/RECORD.md (imm-fold sections) |
| OPERATOR-ENTRY | the operator_entry skeleton | CLOSED (attributed) | 1.05M/call = 4.4% of attention, a dispatch floor on the smallest cases — diminishing returns | design-retrospectives/cross-round-retrospective-20261116.md |
| RELOAD-649K | the ~649k/call reload boundary on attention | RESOLVED 2026-11-16 | no defect — a block-membership tooling artifact plus the guard blocks' own block-scoped reloads, since deleted by the guard predicate (728k→609k, ~403k after the edge-reload deferral) | design-retrospectives/cross-round-retrospective-20261116.md |
| MIR-LICM | blanket loop-invariant hoisting at MIR | CLOSED | register-pressure perturbation outweighs per-iteration savings; unbounded hoisting is a compile-time convergence bomb; the loop-analysis machinery stays reusable | DESIGN-ISSUE-mir-optimize.md |
| P3B-HOIST | capped loop-invariant sconst hoist | CLOSED (one axis untested) | a cap of 4 keeps convergence but shrinks wins to noise, measured net negative twice; the pressure-aware axis (live-range accounting, multi-use-only) is the recorded untested direction | k3-loop-materialization-20261114/RECORD.md (P3b/P3b2 sections) |
| STORE-HALF | the guard predicate's store half | CLOSED | this corpus's contiguous staging manifests on the load side only — zero accepts measured; the machinery stays wired for future kernels | k3-loop-materialization-20261114/RECORD.md |
| LOOP-REVERSAL | counted-loop countdown reversal | CLOSED 2026-11-16 by census | the induction is load-bearing for lane addressing in every staging loop (23/23 candidate back edges) — the strict form's accept class is empty | k3-loop-materialization-20261114/RECORD.md (free-exploration sections) |
| GUARD-SMALL-DIVISOR | the guard predicate's small-divisor declines (4,459 sites) | DECLINED (correctly) | narrow windows (row widths 2-8) spanning rows by construction — the runtime guard is the correct form; re-openable only by a new decomposition axis | the guard-predicate sections of k3-loop-materialization-20261114/RECORD.md |

Maintained at each round's close together with the INDEX row, the Snapshot
block and paired_cases.json. New leads from a round's diagnosis or the
declined-weight census get their row here before implementation starts.
