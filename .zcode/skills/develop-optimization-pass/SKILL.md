---
name: develop-optimization-pass
description: >-
  Develop or improve ONE compiler optimization in this project (a100c): locate a
  real, measured opportunity (a recorded lead, a fresh census, or a closed class
  split on a new axis), let the per-site dynamic census kill weak candidates
  before implementation, write the surviving candidate's rule contract before
  coding, place it in the right layer (pass, lowering, backend, emitter),
  implement it with a behavior switch and traceable counters, validate
  positive/negative/regression evidence through the candidate evaluator, and
  record it for reuse. Use for any pass-development or pass-improvement task
  under human direction.
---

# develop-optimization-pass

The focused skill for building one optimization inside this repository's
compiler (`a100c/`). It is the middle layer of the optimization skill family:

- [optimization](../optimization/SKILL.md) owns the human-guided lifecycle and
  when optimization is allowed at all;
- [profile-to-compiler-pass](../profile-to-compiler-pass/SKILL.md) owns turning
  fresh profiles into a recommendation;
- **this skill** owns the development loop once a candidate direction exists:
  rule contract → implementation → validation → record;
- [compiler-pass-porting](../compiler-pass-porting/SKILL.md) reuses a recorded
  optimization on a new compiler or IR revision.

Load the references you need, not all of them at once:

- [the rule contract](references/rule-contract.md) — the seven fields every
  rewrite rule must state before implementation, and how each field is *proven*
  (not asserted) in this repo;
- [repo interfaces](references/repo-interfaces.md) — the concrete commands for
  compiling, dumping IR/asm, censusing emitted forms, collecting the paired
  dynamic-instruction metric, running correctness checks and writing records;
- [case library](references/case-library.md) — the distilled, reusable
  techniques and lessons from the recorded rounds in
  `docs/compiler-agent/optimizations/` (query it before designing anything);
- [the exploration round](references/exploration-round.md) — the time-boxed
  no-preselected-candidate round type over the current default: fresh
  dynamic-weighted census in, evidence-decided candidates out, decline-by-
  census as a first-class outcome.

## The loop

1. **Locate a real opportunity.** Never start from a transform you want to
   apply; start from a measured or directly observable cost: a metrics origin
   class from `tools/profiling/`, a static or dynamic-weighted census of the
   emitted forms, a recorded open lead in
   [LEADS.md](../../../../docs/compiler-agent/optimizations/LEADS.md) or the
   declined-weight census's ranked backlog
   (`tools/optimization/declined_weight.py`), or an exploration
   pass over the current default (a fresh census that may also split a closed
   class on a NEW axis — a "structural" verdict is lever-specific; cite the
   closed verdict's exact lever before reopening). Check the case library
   first: the backend may already do it, or a prior round may have measured
   it net negative (a closed lead stays closed until its recorded axis is
   split, never retried unchanged). The per-site dynamic census can kill a
   candidate before implementation — an empty accept class is a first-class
   decline (the counted-loop reversal precedent: zero implementation cost).
2. **Write the rule contract first.** Every rewrite you will implement gets
   the seven fields of [the rule contract](references/rule-contract.md) —
   match pattern, legality, transform, profitability, refusal conditions,
   analysis dependencies, placement — written down and reviewed *before* code.
   If a field cannot be stated concretely, the candidate is not ready.
3. **Choose the layer by evidence, not preference.** Existing pass config →
   reusable new pass → lowering → backend selection/allocation → emitter
   peephole. The emitter peephole is legitimate only for costs created at or
   after allocation (e.g. the physical-register form); a cost visible in MIR
   belongs upstream. State why the chosen layer is the first one that can see
   the pattern, and which existing switches share that layer — each is an
   interaction to measure, not to discover (the walk-back rides the deferral
   switch; the rotation recolored the allocator). Architecture-contract changes (new IR ops, new pipeline stages,
   new declared passes) require the recorded DesignIssue route and fresh
   independent review — see AGENTS.md; do not slip them in as "implementation".
4. **Implement with the established controls.** One behavior switch
   (`A100C_<NAME>=off`, plumbed through `CompileOptions` into
   `identity_part()`), match-position annotations in the emitted stream,
   fired/declined counters in the artifact stats, and tests beside the other
   round tests. No operator/kernel/benchmark-name branching anywhere
   (`tools/check_no_name_dispatch.py --witness` must fail).
5. **Validate the contract, then the corpus — through the evaluator.**
   `tools/optimization/evaluate_candidate.py` is the standard chain's
   executor: `--steps census,offcontrol,correctness,witnesses --witness-mode`
   gives the fired/declined counters, the on/off instruction-stream change
   surface, the byte-exact off-control, execute-and-compare under each
   case's own policy, and the four witnesses. The round's own test module
   (positive, refusal, off-switch checks), the family scan and the
   full-input regression remain run_scan/test jobs (background + journal).
   Numeric policy never changes; tolerances and references are read from
   the case. A failed check is evidence, not an obstacle: fix the rule or
   record the refusal.
6. **Measure paired, same tree — through the evaluator's paired step.**
   `--steps paired` runs both configurations over the paired set
   (`tools/optimization/paired_cases.json`; refresh its baselines at each
   round's close) and reports per-call AND program-region marginals plus the
   round delta. Judge small cases on program-region (the deterministic
   column); per-call totals carry the runtime noise band. Report regressions
   as regressions. The proxy metric (guest dynamic instructions per call) is
   the judge; QEMU wall time is auxiliary; no board-speedup claim without
   board evidence.
7. **Record and feed back.** Write the record under
   `docs/compiler-agent/optimizations/` in the established format and update
   `INDEX.md`. Anything the round taught about *how to develop* rules (a new
   proof hole, a new census form, a reusable legality argument) goes back into
   this skill's references — that is what makes the next round cheaper.

## Hard rules

- Correctness is load-bearing, and the full-input regression is TIERED (the
  policy lives in [repo interfaces](references/repo-interfaces.md)): every
  round owes the tier-A set (its test module, the evaluator chain over the
  paired set, the census-affected family scans, the multi-worker spot
  checks); the complete 2,734-case run is owed by TRIGGER, not by default —
  a default flip, the closing round of an amortized batch, a diff set grown
  near-full. Otherwise the incremental tier covers the changed identities
  and the unchanged ones reuse the still-bound evidence, recorded as reuse.
  A deferred full run is written as DEFERRED in the RECORD and cleared by
  the next default-changing round — never silently skipped.
- A rewrite that fires zero times on the corpus is still delivered if its
  machinery is validated and the zero is measured and explained (the store-half
  precedent) — but say exactly that; do not let it ride as an unmeasured
  "improvement".
- Declined is a first-class outcome: each refusal condition must be observable
  (counter or annotation), so a future round can widen it deliberately.
- The third peephole over one form family triggers the canonicalization
  question — a single earlier point that emits the canonical form once.
  Peephole count is a signal, not a trophy.
- Never present a plan, a scaffold, or a generated artifact as a done
  optimization. Executed-and-compared or not done.
