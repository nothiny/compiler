# The pre-implementation census (the selection evidence)

Method: fresh `collect_metrics` on attention [4,4,32,64] f16 at the
campaign-start default (`../campaign-20261116/attn-census/`, raw counts
kept for this census), the emitted stream joined per-pc with the objdump
address map (the metrics tool's own affine offset), then a per-block walk
of `program.S` tracking the active (avl, sew, lmul, policy) region and
proving each config-redundant setter's dst dead by the block-local
register scan (branch operands checked; block boundary = stop).

Result: **21 sites, 432,128 dynamic instructions/call = 3.21% of
attention's per-call total** (13,448,792):

| block | weight/call |
|---|---|
| .Lchunk18_body | 196,608 |
| .Lchunk9_body | 163,840 |
| .Lchunk20_body | 32,768 |
| .Lchunk22_body | 32,768 |
| .Lchunk3_body | 2,048 |
| .Lchunk25_body | 2,048 |
| .Lchunk4/.Lchunk15/.Lchunk16/.Lchunk17_body | 512 each |

Every site is an x0-AVL e32m1 setter whose config duplicates the active
region and whose vl result has no MIR reader (verified: cvr/slr/rgo/tsr
classes have no readers in stage.mir.allocated.txt) — the dedup declined
them solely on dst != vresult (the allocator chose a fresh dead dst per
setter: a2 vs s1, t5 vs t4).

Calibration: predicted -3.21% per-call on attention; the paired step
measured **-3.198%** (0.01 points).

The declined-weight census at campaign entry (imm-fold 3,495/call ~0.02%,
branch-fuse 0 — both dry) is in `../campaign-20261116/dw/`.
