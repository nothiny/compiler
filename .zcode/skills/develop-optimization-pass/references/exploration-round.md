# The exploration round

A time-boxed round over the **current default** with no pre-selected
candidate. The free-exploration round (2026-11-16) validated the shape:
five hours from a fresh opcode ranking to three evidence-decided outcomes —
two accepted rules and one census-killed candidate at zero implementation
cost.

## When to choose it

- after a large default change (the cost distribution moved: a fresh census
  ranks the new landscape, old leads may be stale);
- when [LEADS.md](../../../../docs/compiler-agent/optimizations/LEADS.md)
  has no ranked OPEN lead, or its open leads' axes are exhausted;
- as the entry to a widening pass, seeded by the declined-weight census
  (`tools/optimization/declined_weight.py` — the ranked refusal backlog).

## The contract of the time box

1. **Entry = a fresh dynamic-weighted census.** Per-case
   `tools/profiling/collect_metrics.py` at the default configuration, joined
   per-pc with the compiler-side manifest: an opcode/origin ranking plus
   per-site weights, plus the declined-form census. The census is the whole
   selection filter — no contract is written for a candidate whose accept
   class is empty or whose dynamic weight sits in the noise envelope.
2. **The box holds several small candidates; selection is what relaxes,
   never validation.** Every candidate promoted to implementation gets its
   own full seven-field rule contract and the complete evaluator chain —
   an exploration round is not a license to skip steps 2-6 of the loop.
3. **Reopening a closed class requires citing the closed verdict's exact
   lever** (LEADS.md's closure axis). The sconst precedent: "structural"
   closed hoisting; the form axis (li+add → addi) was still open.
4. **Decline-by-census is a first-class outcome.** The census table IS the
   record (the counted-loop reversal precedent: 23/23 candidate back edges
   load-bearing → closed with axis, zero implementation spent).
5. **Exits are enumerated**: each ranked candidate ends as (a) promoted —
   contract + evaluator chain + full record, (b) killed by census — a
   LEADS.md row with its closure axis, or (c) parked — a LEADS.md OPEN row
   with what evidence would revive it.

## Recording

One RECORD for the round: the ranked census, each candidate's outcome and
evidence, the calibration row (census prediction vs measured, per case —
the census stays an acceptance instrument only while its error bar holds),
and the LEADS.md rows it opened, closed or split. Round-close duties
(INDEX row, Snapshot, paired_cases.json) apply unchanged.
