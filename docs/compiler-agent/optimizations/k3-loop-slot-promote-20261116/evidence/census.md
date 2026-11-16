# The pre-implementation census (the selection evidence)

Entry point: the campaign's post-R1 attention metrics (the R1 chain's
paired collection, default configuration) — per-call 13,018,712 with
const-materialization 2,190,851 (16.8%), op:sadd 1,733,632, reload
400,909. The staging loops' per-iteration base complex (the per-access
`lui+addiw` offset materialization — out of the imm12 window, the
imm-fold's declined_range class — plus the sadd, plus the amortized ws
spill reload) spans ~29 access sites per iteration across the 9 hot
loops (all 32,768 iterations/call).

Prediction: promoting the (loop-invariant ws, constant offset) sums to
preheader-filled frame slots removes ~2 ops per site per iteration on
the sites whose constants survive range-declines — estimated
-1.3..-2.0M/call on attention (-10..-15%).

Measured (the implementation smoke, /tmp collection preserved in this
round's RECORD numbers): **-1,550,850/call = -11.91%**
(13,018,692 -> 11,467,842): const-materialization -646,656, op:sadd
-841,216, reload +565,759 (the new per-block sreloads and the ws spill
shape). 58 groups / 58 sites promoted (58 fresh 8-byte slots; the
frame grows 464 bytes).

Calibration: the prediction interval contained the measurement; the
site-level census (58 sites vs the ~29/iteration estimate — the
estimate under-counted the smaller loops' sites) explains the residual.
