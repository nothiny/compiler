# a100c emitted program: attention_forward_kernel
# source: home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py
# specialization identity: f0cf25b0701c3d2b
# compiler revision: 00aae99d4c34bdcd
# target model: a100-rvv1-vlen1024/1 (VLEN=1024, file=4096B)
# options: no-chunk-mask-split,no-loop-const-hoist
# argument layout: 3aca8bee6fffa2c6
# every instruction below traces to a selected MIR op: [opN] carries the source location
# passes: passes=default
    .text
    .globl operator_workspace_private
    .type operator_workspace_private, @function
operator_workspace_private:
    li a0, 93560
    ret
    .size operator_workspace_private, .-operator_workspace_private
    .globl operator_workspace_shared
    .type operator_workspace_shared, @function
operator_workspace_shared:
    li a0, 0
    ret
    .size operator_workspace_shared, .-operator_workspace_shared
    .globl operator_entry
    .type operator_entry, @function
    # [peephole] removed 68 redundant vsetvli, 46 redundant li, 25 dead-vl setters to x0-dst
    # [peephole-branch] removed 25 bare-stub jumps, fused 49 compare+branch pairs (declined: 24 stubs, 0 compares)
operator_entry:  # fn operator_entry
addi sp, sp, -576
sd ra, 0(sp)
sd s1, 8(sp)
sd s2, 16(sp)
sd s3, 24(sp)
sd s4, 32(sp)
sd s5, 40(sp)
sd s6, 48(sp)
sd s7, 56(sp)
sd s8, 64(sp)
sd s9, 72(sp)
sd s10, 80(sp)
sd s11, 88(sp)
mv t0, a0
.Lentry:  # block entry
sd t0, 112(sp)  # [op0]
ld t0, 112(sp)  # [op1] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op2] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op3] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 128(sp)  # [op4] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 24(t0)  # [op5] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 312(sp)  # [op6] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lwu t2, 40(t0)  # [op7] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lwu s1, 44(t0)  # [op8] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op9] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op10] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op11] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 144(sp)  # [op12] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 144(sp)  # [op13] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op14] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 136(sp)  # [op15] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op16] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op17] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 24(t1)  # [op18] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 120(sp)  # [op19] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 120(sp)  # [op20] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw a3, t1, 0  # [op21] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op22] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op23] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 40(t1)  # [op24] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 152(sp)  # [op25] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 152(sp)  # [op26] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op27] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op28] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op29] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld a1, 56(t1)  # [op30] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 1  # [op31] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli a2, t1, e64, m1, ta,ma  # [op32] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.x v1, a1  # [op33] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.v v2, v1  # [op34] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli x0, t1, e32, m1, ta,ma  # [op35] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vfncvt.f.f.w v1, v2  # [op36] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.x.s a4, v1  # [op37] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op38] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op39] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 72(t1)  # [op40] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw a5, t1, 0  # [op41] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op42] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op43] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 88(t1)  # [op44] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op45] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op46] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op47] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 104(t1)  # [op48] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw a6, t1, 0  # [op49] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op50] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op51] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 120(t1)  # [op52] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw a7, t1, 0  # [op53] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op54] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op55] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 136(t1)  # [op56] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s2, t1, 0  # [op57] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op58] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op59] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 152(t1)  # [op60] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s3, t1, 0  # [op61] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op62] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op63] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 168(t1)  # [op64] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op65] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op66] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op67] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 184(t1)  # [op68] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s4, t1, 0  # [op69] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op70] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op71] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 200(t1)  # [op72] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s5, t1, 0  # [op73] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op74] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op75] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 216(t1)  # [op76] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op77] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op78] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op79] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 232(t1)  # [op80] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op81] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 160(sp)  # [op82] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op83] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op84] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 248(t1)  # [op85] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op86] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 168(sp)  # [op87] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op88] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op89] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 264(t1)  # [op90] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op91] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 176(sp)  # [op92] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op93] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op94] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 280(t1)  # [op95] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op96] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 184(sp)  # [op97] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t0)  # [op98] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 8(t1)  # [op99] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 296(t1)  # [op100] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t1, t1, 0  # [op101] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 0(t0)  # [op102] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 8(t0)  # [op103] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 312(t0)  # [op104] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t0, t0, 0  # [op105] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t0, 192(sp)  # [op106] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 128(sp)  # [op107] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 0(t0)  # [op108] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t0, 200(sp)  # [op109] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 128(sp)  # [op110] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s6, 56(t0)  # [op111] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 128(sp)  # [op112] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 112(t0)  # [op113] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t0, 216(sp)  # [op114] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 128(sp)  # [op115] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 168(t0)  # [op116] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t0, 248(sp)  # [op117] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 144(sp)  # [op118] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 152(sp)  # [op119] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul t0, t1, t0  # [op120] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t0, 208(sp)  # [op121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 1  # [op122] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 120(sp)  # [op123] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul t0, t0, t1  # [op124] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 208(sp)  # [op125] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul s7, t0, t1  # [op126] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t0, t2  # [op127] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv s8, s1  # [op128] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 0  # [op129] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lprog_head  # [op130] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lprog_head:  # block prog_head
    # [peephole-cmpfuse] slt t2, t0, s7 removed (fused into the branch)
blt t0, s7, .Lbrc132_true  # [op132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lprog_exit  # [op132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc132_true:  # [op132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv a1, t1  # [op132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lprog_body  # [op132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lprog_body:  # block prog_body
sd t0, 256(sp)  # [op133]
li t1, 1  # [op134] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 120(sp)  # [op135] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
divu s1, t2, t0  # [op137] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul s1, s1, t0  # [op138] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sub s9, t2, s1  # [op139] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul s1, t1, t0  # [op140] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
divu a2, t2, s1  # [op141] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 208(sp)  # [op142] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
divu s10, a2, t1  # [op143] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul s10, s10, t1  # [op144] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sub a2, a2, s10  # [op145] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mul s1, s1, t1  # [op146] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s1, s9, 0  # [op147] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd s1, 272(sp)  # [op148] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw s1, a2, 0  # [op149] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t0, t0, 0  # [op150] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addiw t0, t1, 0  # [op151] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 112(sp)  # [op152] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 16(t0)  # [op153] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 224(sp)  # [op154] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 8(t0)  # [op155] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 136(sp)  # [op156] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:31:13
divw t1, s1, t0  # [op157] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:31:13
sd t1, 232(sp)  # [op158] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:31:13
divw t1, s1, t0  # [op159] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:32:13
mulw t0, t1, t0  # [op160] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:32:13
subw t0, s1, t0  # [op161] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:32:13
sd t0, 240(sp)  # [op162] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:32:13
li t1, 0  # [op163] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op164] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk1_body  # [op166] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk1_exit  # [op166] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc166_true -> .Lchunk1_body removed
    # [peephole-stub] removed: j .Lchunk1_body
.Lchunk1_exit:  # block chunk1_exit
li t0, 0  # [op167] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op168] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc171_true  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op170] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk2_exit  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc171_true:  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk2_body  # [op171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk1_body:  # block chunk1_body
    # [peephole-dead-li2] [op172] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op173] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op174] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vid.v v1  # [op176] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vadd.vx v1, v1, t1  # [op177] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vsetvli t2, x0, e64, m2, ta,ma  # [op178] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vid.v v2  # [op179] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vadd.vx v2, v2, t1  # [op180] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
li t2, 4  # [op181] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vmul.vx v2, v2, t2  # [op182] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
li t2, 0  # [op183] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
ld s1, 224(sp)  # [op184] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
add t2, s1, t2  # [op185] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vsetvli s1, x0, e32, m1, ta,ma  # [op186] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
vsuxei64.v v1, (t2), v2  # [op187] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:34:14
    # [peephole-immfold] li t2, 32 folded into the immediate
addi a1, a1, 32  # [op189] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op190] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op191] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk1_body  # [op194] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op193] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk1_exit  # [op194] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc194_true -> .Lchunk1_body removed
    # [peephole-stub] removed: j .Lchunk1_body
.Lchunk2_exit:  # block chunk2_exit
li t1, 93448  # [op195] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 224(sp)  # [op196] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op197] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw t1, 0(t1)  # [op198] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 288(sp)  # [op199] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93456  # [op200] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op201] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93464  # [op203] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op204] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw t1, 0(t1)  # [op205] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 296(sp)  # [op206] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93472  # [op207] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op208] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op209] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93480  # [op210] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op211] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw a2, 0(t1)  # [op212] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93488  # [op213] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op214] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op215] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93496  # [op216] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op217] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw s9, 0(t1)  # [op218] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93504  # [op219] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op220] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op221] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93512  # [op222] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op223] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw s10, 0(t1)  # [op224] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93520  # [op225] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op226] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op227] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93528  # [op228] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op229] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw s11, 0(t1)  # [op230] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93536  # [op231] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op232] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 0(t1)  # [op233] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93544  # [op234] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op235] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
lw t1, 0(t1)  # [op236] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 304(sp)  # [op237] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93552  # [op238] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t0, t0, t1  # [op239] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t0, 0(t0)  # [op240] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 0  # [op241] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 64  # [op242] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc245_true  # [op245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op244] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk3_exit  # [op245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc245_true:  # [op245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t3, a1  # [op245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk3_body  # [op245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk2_body:  # block chunk2_body
sd t2, 264(sp)  # [op246]
    # [peephole-dead-li2] [op247] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op248] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-dead-li2] [op249] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vid.v v1  # [op251] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
ld s1, 264(sp)  # [op252] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vadd.vx v1, v1, s1  # [op253] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
    # [peephole-dead-li2] [op254] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vsetvli t0, x0, e64, m2, ta,ma  # [op255] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vid.v v2  # [op256] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vadd.vx v2, v2, s1  # [op257] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
li t0, 4  # [op258] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vmul.vx v2, v2, t0  # [op259] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
li t1, 256  # [op260] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
ld t0, 224(sp)  # [op261] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
add t1, t0, t1  # [op262] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
    # [peephole-dead-li2] [op263] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vsetvli t2, x0, e32, m1, ta,ma  # [op264] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
vsuxei64.v v1, (t1), v2  # [op265] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:35:14
ld t2, 168(sp)  # [op266] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:36:22
ld t1, 232(sp)  # [op267] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:36:22
mulw a2, t1, t2  # [op268] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:36:22
ld t2, 240(sp)  # [op269] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:36:42
mulw s9, t2, s5  # [op270] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:36:42
mulw s10, t1, a7  # [op271] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:37:22
mulw s11, t2, a5  # [op272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:37:42
ld t3, 192(sp)  # [op273] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:38:22
mulw t3, t1, t3  # [op274] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:38:22
ld t1, 176(sp)  # [op275] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:38:42
mulw t4, t2, t1  # [op276] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:38:42
ld t1, 160(sp)  # [op277] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:26
ld t2, 272(sp)  # [op278] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:26
mulw t5, t2, t1  # [op279] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:26
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op281] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-immfold] li t1, 32 folded into the immediate
addiw t2, s1, 32  # [op283] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93448  # [op284] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t1, t0, t1  # [op285] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw a2, 0(t1)  # [op286] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 93456  # [op287] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, t1  # [op288] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 216(sp)  # [op289] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 0(s1)  # [op290] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93464  # [op291] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, s1  # [op292] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw s9, 0(s1)  # [op293] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93472  # [op294] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, s1  # [op295] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 0(s1)  # [op296] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93480  # [op297] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, s1  # [op298] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw s10, 0(s1)  # [op299] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93488  # [op300] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, s1  # [op301] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s1, 200(sp)  # [op302] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd s1, 0(a2)  # [op303] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li a2, 93496  # [op304] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, a2  # [op305] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw s11, 0(a2)  # [op306] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li a2, 93504  # [op307] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, a2  # [op308] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd s1, 0(a2)  # [op309] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93512  # [op310] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, s1  # [op311] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw t3, 0(s1)  # [op312] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93520  # [op313] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, s1  # [op314] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s1, 248(sp)  # [op315] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd s1, 0(a2)  # [op316] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li a2, 93528  # [op317] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, a2  # [op318] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw t4, 0(a2)  # [op319] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li a2, 93536  # [op320] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add a2, t0, a2  # [op321] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd s1, 0(a2)  # [op322] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93544  # [op323] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add s1, t0, s1  # [op324] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sw t5, 0(s1)  # [op325] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li s1, 93552  # [op326] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
add t0, t0, s1  # [op327] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 0(t0)  # [op328] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op329] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk2_body  # [op332] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op331] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk2_exit  # [op332] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc332_true -> .Lchunk2_body removed
    # [peephole-stub] removed: j .Lchunk2_body
.Lchunk3_exit:  # block chunk3_exit
li t0, 0  # [op333] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op334] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc337_true  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op336] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk4_exit  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc337_true:  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk4_body  # [op337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk3_body:  # block chunk3_body
sd t0, 280(sp)  # [op338]
li t0, 32  # [op339] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 288(sp)  # [op341] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld s1, 296(sp)  # [op342] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
addw t0, t2, s1  # [op343] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld a1, 304(sp)  # [op344] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
addw t4, t0, a1  # [op345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-dead-li2] [op346] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t0, x0, e64, m2, ta,ma  # [op347] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vid.v v2  # [op348] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld t0, 280(sp)  # [op349] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vadd.vx v2, v2, t0  # [op350] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li t1, 4  # [op351] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vmul.vx v2, v2, t1  # [op352] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
sd t0, 104(sp)  # [op353] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
addi t0, sp, 320  # [op353] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vs2r.v v2, (t0)  # [op353] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld t0, 104(sp)  # [op353] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li t5, 0  # [op354] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld t1, 224(sp)  # [op355] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
add t5, t1, t5  # [op356] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-dead-li2] [op357] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t6, x0, e32, m1, ta,ma  # [op358] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
sd t0, 104(sp)  # [op359] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
addi t0, sp, 320  # [op359] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vl2re8.v v2, (t0)  # [op359] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld t0, 104(sp)  # [op359] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vluxei64.v v1, (t5), v2  # [op360] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-dead-li] [op361] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-superseded-vsetvli] [op362] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-li] [op363] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t5, x0, e32, m1, ta,ma  # [op364] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vadd.vx v1, v1, t4  # [op365] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li t4, 32  # [op366] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli x0, t4, e16, m1, ta,ma  # [op367] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
mv t4, t0  # [op368] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
mv t2, t2  # [op369] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
add t2, t4, t2  # [op370] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
mv s1, s1  # [op371] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
add t2, t2, s1  # [op372] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
mv s1, a1  # [op373] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
add t2, t2, s1  # [op374] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li s1, 2  # [op375] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
mul t2, t2, s1  # [op376] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld s1, 216(sp)  # [op377] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
add t2, s1, t2  # [op378] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vle16.v v1, 0(t2)  # [op379] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-dead-li2] [op380] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t2, x0, e64, m2, ta,ma  # [op381] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-immfold] li t2, 384 folded into the immediate
addi t1, t1, 384  # [op383] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li t2, 32  # [op384] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli x0, t2, e16, m1, ta,ma  # [op385] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vfwcvt.f.f.v v2, v1  # [op386] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-li] [op387] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t2, x0, e32, m1, ta,ma  # [op388] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vmv.v.v v1, v2  # [op389] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-dead-li] [op390] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-superseded-vsetvli] [op391] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-li] [op392] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t2, x0, e32, m1, ta,ma  # [op393] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
sd t0, 104(sp)  # [op394] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
addi t0, sp, 320  # [op394] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vl2re8.v v2, (t0)  # [op394] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
ld t0, 104(sp)  # [op394] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsuxei64.v v1, (t1), v2  # [op395] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
li t1, 32  # [op396] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
vsetvli t1, t1, e16, m1, ta,ma  # [op397] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:40:9
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, t3, 32  # [op399] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-immfold] li t1, 32 folded into the immediate
addiw t0, t0, 32  # [op401] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 64  # [op402] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc405_true  # [op405] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op404] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk3_exit  # [op405] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc405_true:  # [op405] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t3, a1  # [op405] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk3_body  # [op405] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk4_exit:  # block chunk4_exit
li t0, 0  # [op406] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 64  # [op407] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc410_true  # [op410] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op409] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk5_exit  # [op410] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc410_true:  # [op410] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op410] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk5_body  # [op410] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk4_body:  # block chunk4_body
    # [peephole-dead-li2] [op411] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op412] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op413] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmv.v.x v1, a3  # [op415] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vsetvli t1, x0, e64, m2, ta,ma  # [op416] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vid.v v2  # [op417] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vadd.vx v2, v2, t2  # [op418] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
li t1, 4  # [op419] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmul.vx v2, v2, t1  # [op420] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
li s1, 256  # [op421] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
ld t1, 224(sp)  # [op422] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
add s1, t1, s1  # [op423] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vsetvli t3, x0, e32, m1, ta,ma  # [op424] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vluxei64.v v4, (s1), v2  # [op425] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmslt.vv v1, v4, v1  # [op426] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vsetvli t3, x0, e64, m2, ta,ma  # [op427] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
    # [peephole-immfold] li t3, 640 folded into the immediate
addi t3, t1, 640  # [op429] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vsetvli t4, x0, e32, m1, ta,ma  # [op430] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
li t4, 1  # [op431] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmv.v.x v4, t4  # [op432] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
li t4, 0  # [op433] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmv.v.x v5, zero  # [op434] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmv1r.v v0, v1  # [op435] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmerge.vvm v1, v5, v4, v0  # [op436] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vsuxei64.v v1, (t3), v2  # [op437] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:41:13
vmv.v.x v1, a6  # [op438] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
    # [peephole-superseded-vsetvli] [op439] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vsetvli t3, x0, e32, m1, ta,ma  # [op440] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vluxei64.v v4, (s1), v2  # [op441] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vmul.vv v1, v4, v1  # [op442] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vsetvli s1, x0, e64, m2, ta,ma  # [op443] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
    # [peephole-immfold] li s1, 896 folded into the immediate
addi t1, t1, 896  # [op445] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vsetvli s1, x0, e32, m1, ta,ma  # [op446] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
vsuxei64.v v1, (t1), v2  # [op447] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:26
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op449] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t2, t2, t0  # [op450] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op451] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk4_body  # [op454] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op453] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk4_exit  # [op454] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc454_true -> .Lchunk4_body removed
    # [peephole-stub] removed: j .Lchunk4_body
.Lchunk5_exit:  # block chunk5_exit
li t0, 0  # [op455] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op456] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc459_true  # [op459] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op458] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk6_exit  # [op459] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc459_true:  # [op459] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op459] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk6_body  # [op459] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk5_body:  # block chunk5_body
    # [peephole-dead-li2] [op460] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op461] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-immfold] li t0, 32 folded into the immediate
addi a1, a1, 32  # [op463] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op464] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op465] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op467] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk5_body  # [op470] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op469] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk5_exit  # [op470] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc470_true -> .Lchunk5_body removed
    # [peephole-stub] removed: j .Lchunk5_body
.Lchunk6_exit:  # block chunk6_exit
li t0, 0  # [op471] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op472] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc475_true  # [op475] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op474] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk7_exit  # [op475] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc475_true:  # [op475] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op475] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk7_body  # [op475] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk6_body:  # block chunk6_body
    # [peephole-dead-li2] [op476] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op477] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op478] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vsetvli t2, x0, e64, m2, ta,ma  # [op479] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vid.v v2  # [op480] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vadd.vx v2, v2, t1  # [op481] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
li t2, 64  # [op482] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vmv.v.x v4, t2  # [op483] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vdiv.vv v2, v2, v4  # [op484] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
li t2, 8  # [op485] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vmul.vx v2, v2, t2  # [op486] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
li t2, 1024  # [op487] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
ld s1, 224(sp)  # [op488] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
add t2, s1, t2  # [op489] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vluxei64.v v4, (t2), v2  # [op490] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
vsetvli t2, x0, e32, m1, ta,ma  # [op491] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:17
    # [peephole-immfold] li t2, 32 folded into the immediate
addi a1, a1, 32  # [op493] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op494] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op495] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk6_body  # [op498] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op497] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk6_exit  # [op498] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc498_true -> .Lchunk6_body removed
    # [peephole-stub] removed: j .Lchunk6_body
.Lchunk7_exit:  # block chunk7_exit
li t0, 0  # [op499] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t1, 2048  # [op500] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc502_true  # [op502] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
j .Lstg8_exit  # [op502] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
.Lbrc502_true:  # [op502] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
mv t1, t0  # [op502] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
j .Lstg8_body  # [op502] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
.Lchunk7_body:  # block chunk7_body
    # [peephole-dead-li2] [op503] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op504] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 0  # [op505] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-immfold] li t0, 32 folded into the immediate
addi a1, a1, 32  # [op507] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op508] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op509] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-li] [op511] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk7_body  # [op514] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op513] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk7_exit  # [op514] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc514_true -> .Lchunk7_body removed
    # [peephole-stub] removed: j .Lchunk7_body
.Lstg8_body:  # block stg8_body
li t0, 32  # [op515] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e64, m2, ta,ma  # [op516] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vid.v v2  # [op517] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vadd.vx v2, v2, t1  # [op518] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 64  # [op519] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.x v4, t2  # [op520] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vdiv.vv v6, v2, v4  # [op521] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 32  # [op522] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.x v8, t2  # [op523] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vrem.vv v6, v6, v8  # [op524] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vrem.vv v4, v2, v4  # [op525] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 4  # [op526] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v4, v6, t2  # [op527] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t3, 640  # [op528] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
ld s1, 224(sp)  # [op529] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t3, s1, t3  # [op530] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t4, x0, e32, m1, ta,ma  # [op531] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vluxei64.v v1, (t3), v4  # [op532] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t3, x0, e64, m2, ta,ma  # [op533] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v2, v2, t2  # [op534] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 18048  # [op535] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t2, s1, t2  # [op536] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli s1, x0, e32, m1, ta,ma  # [op537] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsuxei64.v v1, (t2), v2  # [op538] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
addw t1, t1, t0  # [op539] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t0, 2048  # [op540] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lstg8_body  # [op542] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
j .Lstg8_exit  # [op542] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-stub] bare trampoline .Lbrc542_true -> .Lstg8_body removed
    # [peephole-stub] removed: j .Lstg8_body
.Lstg8_exit:  # block stg8_exit
li t0, 0  # [op543] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op544] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc547_true  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op546] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk9_exit  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc547_true:  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv s1, t0  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk9_body  # [op547] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk9_exit:  # block chunk9_exit
li t0, 0  # [op548] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 64  # [op549] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc552_true  # [op552] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op551] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk10_exit  # [op552] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc552_true:  # [op552] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op552] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk10_body  # [op552] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk9_body:  # block chunk9_body
li t0, 32  # [op553] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli x0, t0, e16, m1, ta,ma  # [op554] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-dead-li2] [op555] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-li] [op556] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.x v1, zero  # [op558] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t1, x0, e64, m2, ta,ma  # [op559] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vid.v v2  # [op560] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vadd.vx v4, v2, s1  # [op561] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 4  # [op562] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v2, v4, t2  # [op563] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t3, 26240  # [op564] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
ld t1, 224(sp)  # [op565] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t3, t1, t3  # [op566] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli x0, t0, e16, m1, ta,ma  # [op567] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vfwcvt.f.f.v v6, v1  # [op568] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t4, x0, e32, m1, ta,ma  # [op569] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.v v8, v6  # [op570] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op571] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-vsetvli] [op572] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsuxei64.v v8, (t3), v2  # [op573] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op574] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
addw t3, a2, s9  # [op575] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t4, x0, e64, m2, ta,ma  # [op576] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t4, 64  # [op577] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.x v6, t4  # [op578] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vdiv.vv v8, v4, v6  # [op579] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v8, v8, t2  # [op580] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-immfold] li t4, 896 folded into the immediate
addi t4, t1, 896  # [op582] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t5, x0, e32, m1, ta,ma  # [op583] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vluxei64.v v10, (t4), v8  # [op584] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op585] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t4, x0, e32, m1, ta,ma  # [op586] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vadd.vx v8, v10, t3  # [op587] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op588] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t3, x0, e64, m2, ta,ma  # [op589] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vrem.vv v4, v4, v6  # [op590] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v4, v4, t2  # [op591] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-immfold] li t2, 0 folded into the immediate
addi t2, t1, 0  # [op593] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t3, x0, e32, m1, ta,ma  # [op594] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vluxei64.v v6, (t2), v4  # [op595] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op596] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e32, m1, ta,ma  # [op597] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vadd.vv v5, v8, v6  # [op598] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op599] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op600] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 18048  # [op601] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t2, t1, t2  # [op602] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t3, x0, e32, m1, ta,ma  # [op603] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vluxei64.v v4, (t2), v2  # [op604] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-dead-li2] [op605] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.x v6, zero  # [op606] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmsne.vv v4, v4, v6  # [op607] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op608] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e32, m1, ta,ma  # [op609] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vwadd.vx v6, v5, x0  # [op610] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e64, m2, ta,ma  # [op611] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 2  # [op612] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmul.vx v6, v6, t2  # [op613] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op614] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e64, m2, ta,ma  # [op615] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.x.s t2, v6  # [op616] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
ld t3, 200(sp)  # [op617] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t2, t3, t2  # [op618] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t3, t0, e16, m1, ta,ma  # [op619] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv1r.v v0, v4  # [op620] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vle16.v v5, 0(t2), v0.t  # [op621] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op622] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
li t2, 34432  # [op623] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
add t1, t1, t2  # [op624] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-vsetvli] [op625] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vfwcvt.f.f.v v6, v5  # [op626] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e32, m1, ta,ma  # [op627] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.v v8, v6  # [op628] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op629] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-vsetvli] [op630] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsuxei64.v v8, (t1), v2  # [op631] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli x0, t0, e16, m1, ta,ma  # [op632] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv1r.v v0, v4  # [op633] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmerge.vvm v1, v1, v5, v0  # [op634] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op635] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-vsetvli] [op636] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vfwcvt.f.f.v v4, v1  # [op637] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t2, x0, e32, m1, ta,ma  # [op638] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vmv.v.v v1, v4  # [op639] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-superseded-vsetvli] [op640] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-vsetvli] [op641] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsuxei64.v v1, (t1), v2  # [op642] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
vsetvli t1, t0, e16, m1, ta,ma  # [op643] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:42:9
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op645] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw s1, s1, t0  # [op646] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op647] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, s1, t0 removed (fused into the branch)
blt s1, t0, .Lchunk9_body  # [op650] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op649] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk9_exit  # [op650] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc650_true -> .Lchunk9_body removed
    # [peephole-stub] removed: j .Lchunk9_body
.Lchunk10_exit:  # block chunk10_exit
li t0, 0  # [op651] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t1, 2048  # [op652] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc654_true  # [op654] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
j .Lstg11_exit  # [op654] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
.Lbrc654_true:  # [op654] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
mv t1, t0  # [op654] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
j .Lstg11_body  # [op654] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
.Lchunk10_body:  # block chunk10_body
    # [peephole-dead-li2] [op655] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op656] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-immfold] li t0, 32 folded into the immediate
addi a1, a1, 32  # [op658] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op659] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op660] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op662] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk10_body  # [op665] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op664] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk10_exit  # [op665] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc665_true -> .Lchunk10_body removed
    # [peephole-stub] removed: j .Lchunk10_body
.Lstg11_body:  # block stg11_body
li t0, 32  # [op666] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli t2, x0, e64, m2, ta,ma  # [op667] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vid.v v2  # [op668] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vadd.vx v2, v2, t1  # [op669] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t2, 64  # [op670] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.x v4, t2  # [op671] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vdiv.vv v6, v2, v4  # [op672] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t2, 32  # [op673] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.x v8, t2  # [op674] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vrem.vv v6, v6, v8  # [op675] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vrem.vv v4, v2, v4  # [op676] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t2, 4  # [op677] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmul.vx v4, v4, t2  # [op678] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li a2, 384  # [op679] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
ld s1, 224(sp)  # [op680] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
add a2, s1, a2  # [op681] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli s9, x0, e32, m1, ta,ma  # [op682] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vluxei64.v v1, (a2), v4  # [op683] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli a2, x0, e64, m2, ta,ma  # [op684] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmul.vx v2, v2, t2  # [op685] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t2, 42880  # [op686] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
add t2, s1, t2  # [op687] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli s1, x0, e32, m1, ta,ma  # [op688] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsuxei64.v v1, (t2), v2  # [op689] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
addw t1, t1, t0  # [op690] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t0, 2048  # [op691] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lstg11_body  # [op693] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
j .Lstg11_exit  # [op693] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-stub] bare trampoline .Lbrc693_true -> .Lstg11_body removed
    # [peephole-stub] removed: j .Lstg11_body
.Lstg11_exit:  # block stg11_exit
li t0, 0  # [op694] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op695] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc698_true  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op697] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk12_exit  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc698_true:  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk12_body  # [op698] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk12_exit:  # block chunk12_exit
li t1, 51072  # [op699] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
ld t0, 224(sp)  # [op700] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add s1, t0, t1  # [op701] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t1, 59264  # [op702] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add a2, t0, t1  # [op703] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t1, 64  # [op704] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t0, 0  # [op705] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li s9, 32  # [op706] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
j .Lprk13.head  # [op707] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
.Lchunk12_body:  # block chunk12_body
    # [peephole-dead-li2] [op708] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op709] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op710] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli t1, x0, e64, m2, ta,ma  # [op711] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vid.v v2  # [op712] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vadd.vx v2, v2, t2  # [op713] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li t1, 4  # [op714] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmul.vx v2, v2, t1  # [op715] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li s1, 42880  # [op716] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
ld t1, 224(sp)  # [op717] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
add s1, t1, s1  # [op718] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli a2, x0, e32, m1, ta,ma  # [op719] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vluxei64.v v1, (s1), v2  # [op720] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v4, v1  # [op721] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli x0, t0, e16, m1, ta,ma  # [op722] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfncvt.f.f.w v1, v4  # [op723] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-superseded-vsetvli] [op724] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-superseded-vsetvli] [op725] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li s1, 34432  # [op726] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
add s1, t1, s1  # [op727] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli a2, x0, e32, m1, ta,ma  # [op728] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vluxei64.v v4, (s1), v2  # [op729] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v6, v4  # [op730] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli x0, t0, e16, m1, ta,ma  # [op731] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfncvt.f.f.w v4, v6  # [op732] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-superseded-vsetvli] [op733] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-vsetvli] [op734] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfwcvt.f.f.v v6, v1  # [op735] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli s1, x0, e32, m1, ta,ma  # [op736] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v1, v6  # [op737] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli x0, t0, e16, m1, ta,ma  # [op738] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfwcvt.f.f.v v6, v4  # [op739] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli s1, x0, e32, m1, ta,ma  # [op740] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v4, v6  # [op741] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfmul.vv v1, v1, v4  # [op742] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v4, v1  # [op743] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli x0, t0, e16, m1, ta,ma  # [op744] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfncvt.f.f.w v1, v4  # [op745] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-superseded-vsetvli] [op746] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-superseded-vsetvli] [op747] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
li s1, 51072  # [op748] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
add t1, t1, s1  # [op749] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-vsetvli] [op750] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vfwcvt.f.f.v v4, v1  # [op751] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsetvli s1, x0, e32, m1, ta,ma  # [op752] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vmv.v.v v1, v4  # [op753] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
vsuxei64.v v1, (t1), v2  # [op754] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:17
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op756] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t2, t2, t0  # [op757] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op758] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk12_body  # [op761] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op760] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk12_exit  # [op761] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc761_true -> .Lchunk12_body removed
    # [peephole-stub] removed: j .Lchunk12_body
.Lprk13.head:  # block prk13.head
    # [peephole-cmpfuse] slt t2, t0, s9 removed (fused into the branch)
blt t0, s9, .Lprk13.body  # [op763] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
j .Lprk13.exit  # [op763] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-stub] bare trampoline .Lbrc763_true -> .Lprk13.body removed
    # [peephole-stub] removed: j .Lprk13.body
.Lprk13.body:  # block prk13.body
mul t3, t0, t1  # [op764] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-dead-li2] [op765] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli t2, x0, e32, m1, ta,ma  # [op766] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-dead-li2] [op767] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmv.v.x v1, zero  # [op768] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t2, 0  # [op769] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-cmpfuse] slt t4, t2, t1 removed (fused into the branch)
blt t2, t1, .Lprc14.body  # [op771] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
j .Lprc14.exit  # [op771] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-stub] bare trampoline .Lbrc771_true -> .Lprc14.body removed
    # [peephole-stub] removed: j .Lprc14.body
.Lprk13.exit:  # block prk13.exit
li t0, 0  # [op772] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-dead-li2] [op773] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t1, x0, e32, m1, ta,ma  # [op774] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 4286578688  # [op775] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.x v1, t1  # [op776] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op777] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc780_true  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op779] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk15_exit  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc780_true:  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk15_body  # [op780] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lprc14.body:  # block prc14.body
sub t4, t1, t2  # [op781] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
addiw t4, t4, 0  # [op782] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli x0, t4, e32, m1, ta,ma  # [op783] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add t4, t3, t2  # [op784] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t5, 4  # [op785] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
mul t4, t4, t5  # [op786] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add t4, s1, t4  # [op787] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vle32.v v2, 0(t4)  # [op788] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vfredusum.vs v1, v2, v1  # [op789] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-immfold] li t4, 32 folded into the immediate
addi t2, t2, 32  # [op791] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-cmpfuse] slt t4, t2, t1 removed (fused into the branch)
blt t2, t1, .Lprc14.body  # [op793] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
j .Lprc14.exit  # [op793] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-stub] bare trampoline .Lbrc793_true -> .Lprc14.body removed
    # [peephole-stub] removed: j .Lprc14.body
.Lprc14.exit:  # block prc14.exit
    # [peephole-dead-li2] [op794] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli t2, x0, e32, m1, ta,ma  # [op795] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmv.x.s t2, v1  # [op796] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t3, 4  # [op797] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
mul t3, t0, t3  # [op798] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add t3, a2, t3  # [op799] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
sw t2, 0(t3)  # [op800] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-immfold] li t2, 1 folded into the immediate
addi t0, t0, 1  # [op802] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
j .Lprk13.head  # [op803] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
.Lchunk15_exit:  # block chunk15_exit
    # [peephole-dead-li2] [op804] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op805] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.x.s s1, v1  # [op806] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 0  # [op807] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-dead-li2] [op808] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.x v1, zero  # [op809] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op810] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc813_true  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op812] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk16_exit  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc813_true:  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv1r.v v7, v1  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk16_body  # [op813] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk15_body:  # block chunk15_body
    # [peephole-dead-li2] [op814] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op815] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op816] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli t1, x0, e64, m2, ta,ma  # [op817] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vid.v v2  # [op818] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vadd.vx v2, v2, t2  # [op819] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li t1, 4  # [op820] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmul.vx v2, v2, t1  # [op821] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li s1, 59264  # [op822] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
ld t1, 224(sp)  # [op823] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
add s1, t1, s1  # [op824] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli a2, x0, e32, m1, ta,ma  # [op825] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vluxei64.v v4, (s1), v2  # [op826] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmv.v.v v6, v4  # [op827] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli x0, t0, e16, m1, ta,ma  # [op828] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vfncvt.f.f.w v4, v6  # [op829] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-superseded-vsetvli] [op830] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
    # [peephole-vsetvli] [op831] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vfwcvt.f.f.v v6, v4  # [op832] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vsetvli s1, x0, e32, m1, ta,ma  # [op833] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmv.v.v v4, v6  # [op834] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vmv.v.x v5, a4  # [op835] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
vfmul.vv v5, v4, v5  # [op836] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:44:10
li s1, 4286578688  # [op837] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vmv.v.x v4, s1  # [op838] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vsetvli s1, x0, e64, m2, ta,ma  # [op839] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
    # [peephole-immfold] li s1, 640 folded into the immediate
addi s1, t1, 640  # [op841] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vsetvli a2, x0, e32, m1, ta,ma  # [op842] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vluxei64.v v6, (s1), v2  # [op843] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
    # [peephole-dead-li2] [op844] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vmv.v.x v7, zero  # [op845] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vmsne.vv v6, v6, v7  # [op846] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vmv1r.v v0, v6  # [op847] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vmerge.vvm v5, v4, v5, v0  # [op848] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
    # [peephole-superseded-vsetvli] [op849] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
li s1, 59392  # [op850] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
add t1, t1, s1  # [op851] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vsetvli s1, x0, e32, m1, ta,ma  # [op852] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vsuxei64.v v5, (t1), v2  # [op853] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:45:10
vfredmax.vs v2, v5, v4  # [op854] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:48:9
vmv.x.s t1, v2  # [op855] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:48:9
    # [peephole-immfold] li s1, 32 folded into the immediate
addi a1, a1, 32  # [op857] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t2, t2, t0  # [op858] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.x v2, t1  # [op859] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmflt.vv v3, v1, v2  # [op860] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv1r.v v0, v3  # [op861] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmerge.vvm v1, v1, v2, v0  # [op862] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op863] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk15_body  # [op866] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op865] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk15_exit  # [op866] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc866_true -> .Lchunk15_body removed
    # [peephole-stub] removed: j .Lchunk15_body
.Lchunk16_exit:  # block chunk16_exit
    # [peephole-dead-li2] [op867] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op868] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.x.s s1, v1  # [op869] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 0  # [op870] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op871] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc874_true  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op873] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk17_exit  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc874_true:  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk17_body  # [op874] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk16_body:  # block chunk16_body
    # [peephole-dead-li2] [op875] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op876] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op877] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vmv.v.x v1, s1  # [op879] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vsetvli t2, x0, e64, m2, ta,ma  # [op880] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vid.v v2  # [op881] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vadd.vx v2, v2, t1  # [op882] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
li t2, 4  # [op883] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vmul.vx v4, v2, t2  # [op884] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
li a2, 59392  # [op885] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
ld t2, 224(sp)  # [op886] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
add a2, t2, a2  # [op887] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vsetvli s9, x0, e32, m1, ta,ma  # [op888] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vluxei64.v v2, (a2), v4  # [op889] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
vfsub.vv v2, v2, v1  # [op890] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:16
li a2, 1069066811  # [op891] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v1, a2  # [op892] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmul.vv v1, v2, v1  # [op893] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1262485504  # [op894] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v3, a2  # [op895] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfadd.vv v6, v1, v3  # [op896] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfsub.vv v3, v6, v3  # [op897] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfsub.vv v1, v1, v3  # [op898] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 958534664  # [op899] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op900] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 984576714  # [op901] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v8, a2  # [op902] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v8, v6, v1  # [op903] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1008571674  # [op904] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op905] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v6, v8, v1  # [op906] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1029920722  # [op907] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v8, a2  # [op908] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v8, v6, v1  # [op909] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1047920112  # [op910] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op911] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v6, v8, v1  # [op912] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1060205080  # [op913] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v8, a2  # [op914] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v8, v6, v1  # [op915] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1065353216  # [op916] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op917] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.v v9, v6  # [op918] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmacc.vv v9, v1, v8  # [op918] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfcvt.rtz.x.f.v v1, v3  # [op919] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1  # [op920] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v3, a2  # [op921] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsra.vv v3, v1, v3  # [op922] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsub.vv v8, v1, v3  # [op923] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 127  # [op924] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v1, a2  # [op925] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 23  # [op926] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op927] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vadd.vv v3, v3, v1  # [op928] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vadd.vv v1, v8, v1  # [op929] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsll.vv v3, v3, v6  # [op930] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsll.vv v1, v1, v6  # [op931] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.v v6, v3  # [op932] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.v v3, v1  # [op933] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmul.vv v1, v9, v6  # [op934] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfmul.vv v3, v1, v3  # [op935] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 2139095040  # [op936] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op937] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
    # [peephole-dead-li2] [op938] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v1, zero  # [op939] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 1118961664  # [op940] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v8, a2  # [op941] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmflt.vv v8, v8, v2  # [op942] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv1r.v v0, v8  # [op943] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmerge.vvm v3, v3, v6, v0  # [op944] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 3268411392  # [op945] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv.v.x v6, a2  # [op946] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmflt.vv v2, v2, v6  # [op947] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmv1r.v v0, v2  # [op948] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vmerge.vvm v2, v3, v1, v0  # [op949] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
    # [peephole-superseded-vsetvli] [op950] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
li a2, 59520  # [op951] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
add t2, t2, a2  # [op952] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsetvli a2, x0, e32, m1, ta,ma  # [op953] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vsuxei64.v v2, (t2), v4  # [op954] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:49:9
vfredusum.vs v1, v2, v1  # [op955] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:13
vmv.x.s t2, v1  # [op956] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:13
    # [peephole-immfold] li a2, 32 folded into the immediate
addi a1, a1, 32  # [op958] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op959] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv.v.x v1, t2  # [op960] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vfadd.vv v1, v7, v1  # [op961] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op962] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lbrc965_true  # [op965] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op964] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk16_exit  # [op965] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc965_true:  # [op965] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vmv1r.v v7, v1  # [op965] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk16_body  # [op965] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk17_exit:  # block chunk17_exit
li t0, 0  # [op966] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op967] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc970_true  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op969] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk18_exit  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc970_true:  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv s1, t0  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk18_body  # [op970] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk17_body:  # block chunk17_body
    # [peephole-dead-li2] [op971] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op972] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op973] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vmv.v.x v1, s1  # [op975] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vsetvli t1, x0, e64, m2, ta,ma  # [op976] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vid.v v2  # [op977] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vadd.vx v2, v2, t2  # [op978] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
li t1, 4  # [op979] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vmul.vx v2, v2, t1  # [op980] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
li a2, 59520  # [op981] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
ld t1, 224(sp)  # [op982] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
add a2, t1, a2  # [op983] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vsetvli s9, x0, e32, m1, ta,ma  # [op984] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vluxei64.v v4, (a2), v2  # [op985] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vfdiv.vv v1, v4, v1  # [op986] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
    # [peephole-superseded-vsetvli] [op987] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
li a2, 59648  # [op988] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
add a2, t1, a2  # [op989] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
    # [peephole-vsetvli] [op990] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
vsuxei64.v v1, (a2), v2  # [op991] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:50:9
ld a2, 184(sp)  # [op992] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vmv.v.x v1, a2  # [op993] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vsetvli a2, x0, e64, m2, ta,ma  # [op994] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
    # [peephole-immfold] li a2, 256 folded into the immediate
addi a2, t1, 256  # [op996] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vsetvli s9, x0, e32, m1, ta,ma  # [op997] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vluxei64.v v4, (a2), v2  # [op998] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vmul.vv v1, v4, v1  # [op999] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
    # [peephole-superseded-vsetvli] [op1000] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
li a2, 59776  # [op1001] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
add t1, t1, a2  # [op1002] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vsetvli a2, x0, e32, m1, ta,ma  # [op1003] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
vsuxei64.v v1, (t1), v2  # [op1004] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:26
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op1006] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t2, t2, t0  # [op1007] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op1008] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk17_body  # [op1011] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op1010] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk17_exit  # [op1011] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc1011_true -> .Lchunk17_body removed
    # [peephole-stub] removed: j .Lchunk17_body
.Lchunk18_exit:  # block chunk18_exit
li t0, 0  # [op1012] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 32  # [op1013] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc1016_true  # [op1016] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op1015] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk19_exit  # [op1016] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc1016_true:  # [op1016] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op1016] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk19_body  # [op1016] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk18_body:  # block chunk18_body
li t0, 32  # [op1017] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op1018] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-li] [op1019] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vsetvli t1, x0, e64, m2, ta,ma  # [op1020] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vid.v v2  # [op1021] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vadd.vx v2, v2, s1  # [op1022] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
li t1, 64  # [op1023] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vmv.v.x v4, t1  # [op1024] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vdiv.vv v6, v2, v4  # [op1025] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
li t1, 8  # [op1026] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vmul.vx v6, v6, t1  # [op1027] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
li t2, 59904  # [op1028] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
ld t1, 224(sp)  # [op1029] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
add t2, t1, t2  # [op1030] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
vluxei64.v v8, (t2), v6  # [op1031] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
    # [peephole-superseded-vsetvli] [op1032] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:17
addw a2, s10, s11  # [op1033] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t2, x0, e64, m2, ta,ma  # [op1034] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vdiv.vv v6, v2, v4  # [op1035] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li t2, 4  # [op1036] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmul.vx v6, v6, t2  # [op1037] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li s9, 59776  # [op1038] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
add s9, t1, s9  # [op1039] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t3, x0, e32, m1, ta,ma  # [op1040] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vluxei64.v v1, (s9), v6  # [op1041] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1042] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli s9, x0, e32, m1, ta,ma  # [op1043] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vadd.vx v1, v1, a2  # [op1044] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1045] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e64, m2, ta,ma  # [op1046] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vrem.vv v4, v2, v4  # [op1047] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmul.vx v4, v4, t2  # [op1048] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-immfold] li a2, 0 folded into the immediate
addi a2, t1, 0  # [op1050] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli s9, x0, e32, m1, ta,ma  # [op1051] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vluxei64.v v6, (a2), v4  # [op1052] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1053] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e32, m1, ta,ma  # [op1054] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vadd.vv v4, v1, v6  # [op1055] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1056] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e64, m2, ta,ma  # [op1057] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmul.vx v2, v2, t2  # [op1058] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li t2, 18048  # [op1059] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
add t2, t1, t2  # [op1060] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e32, m1, ta,ma  # [op1061] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vluxei64.v v1, (t2), v2  # [op1062] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-dead-li2] [op1063] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv.v.x v5, zero  # [op1064] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmsne.vv v1, v1, v5  # [op1065] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1066] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t2, x0, e32, m1, ta,ma  # [op1067] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vwadd.vx v6, v4, x0  # [op1068] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t2, x0, e64, m2, ta,ma  # [op1069] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li t2, 2  # [op1070] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmul.vx v4, v6, t2  # [op1071] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1072] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t2, x0, e64, m2, ta,ma  # [op1073] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv.x.s t2, v4  # [op1074] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
ld a2, 248(sp)  # [op1075] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
add t2, a2, t2  # [op1076] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli x0, t0, e16, m1, ta,ma  # [op1077] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv1r.v v0, v1  # [op1078] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vle16.v v4, 0(t2), v0.t  # [op1079] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1080] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li t2, 60160  # [op1081] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
add t2, t1, t2  # [op1082] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-vsetvli] [op1083] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vfwcvt.f.f.v v6, v4  # [op1084] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e32, m1, ta,ma  # [op1085] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv.v.v v5, v6  # [op1086] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1087] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-vsetvli] [op1088] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsuxei64.v v5, (t2), v2  # [op1089] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1090] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1091] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
li a2, 26240  # [op1092] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
add t1, t1, a2  # [op1093] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli a2, x0, e32, m1, ta,ma  # [op1094] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vluxei64.v v5, (t1), v2  # [op1095] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv.v.v v6, v5  # [op1096] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli x0, t0, e16, m1, ta,ma  # [op1097] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vfncvt.f.f.w v5, v6  # [op1098] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv1r.v v0, v1  # [op1099] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmerge.vvm v1, v5, v4, v0  # [op1100] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1101] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-vsetvli] [op1102] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vfwcvt.f.f.v v4, v1  # [op1103] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t1, x0, e32, m1, ta,ma  # [op1104] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vmv.v.v v1, v4  # [op1105] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-superseded-vsetvli] [op1106] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-vsetvli] [op1107] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsuxei64.v v1, (t2), v2  # [op1108] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
vsetvli t1, t0, e16, m1, ta,ma  # [op1109] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:51:9
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op1111] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw s1, s1, t0  # [op1112] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op1113] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, s1, t0 removed (fused into the branch)
blt s1, t0, .Lchunk18_body  # [op1116] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op1115] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk18_exit  # [op1116] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc1116_true -> .Lchunk18_body removed
    # [peephole-stub] removed: j .Lchunk18_body
.Lchunk19_exit:  # block chunk19_exit
li t0, 0  # [op1117] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op1118] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc1121_true  # [op1121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op1120] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk20_exit  # [op1121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc1121_true:  # [op1121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t0  # [op1121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk20_body  # [op1121] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk19_body:  # block chunk19_body
    # [peephole-dead-li2] [op1122] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
vsetvli t0, x0, e32, m1, ta,ma  # [op1123] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-immfold] li t0, 32 folded into the immediate
addi a1, a1, 32  # [op1125] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op1126] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op1127] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-li] [op1129] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk19_body  # [op1132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op1131] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk19_exit  # [op1132] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc1132_true -> .Lchunk19_body removed
    # [peephole-stub] removed: j .Lchunk19_body
.Lchunk20_exit:  # block chunk20_exit
li t0, 0  # [op1133] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t1, 2048  # [op1134] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc1136_true  # [op1136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
j .Lstg21_exit  # [op1136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
.Lbrc1136_true:  # [op1136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
mv t1, t0  # [op1136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
j .Lstg21_body  # [op1136] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
.Lchunk20_body:  # block chunk20_body
    # [peephole-dead-li2] [op1137] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op1138] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op1139] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli t2, x0, e64, m2, ta,ma  # [op1140] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vid.v v2  # [op1141] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vadd.vx v2, v2, t1  # [op1142] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t2, 4  # [op1143] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmul.vx v2, v2, t2  # [op1144] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li s1, 60160  # [op1145] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
ld t2, 224(sp)  # [op1146] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add s1, t2, s1  # [op1147] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli a2, x0, e32, m1, ta,ma  # [op1148] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vluxei64.v v1, (s1), v2  # [op1149] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmv.v.v v4, v1  # [op1150] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli x0, t0, e16, m1, ta,ma  # [op1151] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vfncvt.f.f.w v1, v4  # [op1152] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-superseded-vsetvli] [op1153] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-vsetvli] [op1154] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vfwcvt.f.f.v v4, v1  # [op1155] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli s1, x0, e32, m1, ta,ma  # [op1156] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmv.v.v v1, v4  # [op1157] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-superseded-vsetvli] [op1158] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li s1, 68480  # [op1159] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add t2, t2, s1  # [op1160] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli s1, x0, e32, m1, ta,ma  # [op1161] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsuxei64.v v1, (t2), v2  # [op1162] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-immfold] li t2, 32 folded into the immediate
addi a1, a1, 32  # [op1164] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op1165] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op1166] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lchunk20_body  # [op1169] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op1168] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk20_exit  # [op1169] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc1169_true -> .Lchunk20_body removed
    # [peephole-stub] removed: j .Lchunk20_body
.Lstg21_body:  # block stg21_body
li t0, 32  # [op1170] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli t2, x0, e64, m2, ta,ma  # [op1171] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vid.v v2  # [op1172] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vadd.vx v2, v2, t1  # [op1173] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t2, 64  # [op1174] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmv.v.x v4, t2  # [op1175] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vdiv.vv v6, v2, v4  # [op1176] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t2, 32  # [op1177] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmv.v.x v8, t2  # [op1178] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vrem.vv v6, v6, v8  # [op1179] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vrem.vv v4, v2, v4  # [op1180] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t2, 4  # [op1181] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmul.vx v4, v6, t2  # [op1182] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li a2, 59648  # [op1183] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
ld s1, 224(sp)  # [op1184] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add a2, s1, a2  # [op1185] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli s9, x0, e32, m1, ta,ma  # [op1186] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vluxei64.v v1, (a2), v4  # [op1187] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli a2, x0, e64, m2, ta,ma  # [op1188] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmul.vx v2, v2, t2  # [op1189] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t2, 76672  # [op1190] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add t2, s1, t2  # [op1191] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli s1, x0, e32, m1, ta,ma  # [op1192] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsuxei64.v v1, (t2), v2  # [op1193] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
addw t1, t1, t0  # [op1194] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t0, 2048  # [op1195] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lstg21_body  # [op1197] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
j .Lstg21_exit  # [op1197] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-stub] bare trampoline .Lbrc1197_true -> .Lstg21_body removed
    # [peephole-stub] removed: j .Lstg21_body
.Lstg21_exit:  # block stg21_exit
li t0, 0  # [op1198] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t1, 2048  # [op1199] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t1, t0, t1 removed (fused into the branch)
blt t0, t1, .Lbrc1202_true  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t2, 256(sp)  # [op1201] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, t2  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk22_exit  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc1202_true:  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t2, t0  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk22_body  # [op1202] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk22_exit:  # block chunk22_exit
li t1, 84864  # [op1203] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
ld t0, 224(sp)  # [op1204] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
add a2, t0, t1  # [op1205] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li t1, 93056  # [op1206] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
add s9, t0, t1  # [op1207] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li t0, 0  # [op1208] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li s10, 64  # [op1209] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
j .Lkrcols23.head  # [op1210] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
.Lchunk22_body:  # block chunk22_body
    # [peephole-dead-li2] [op1211] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op1212] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 32  # [op1213] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli t1, x0, e64, m2, ta,ma  # [op1214] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vid.v v2  # [op1215] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vadd.vx v2, v2, t2  # [op1216] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li t1, 4  # [op1217] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vmul.vx v2, v2, t1  # [op1218] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li s1, 76672  # [op1219] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
ld t1, 224(sp)  # [op1220] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add s1, t1, s1  # [op1221] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli a2, x0, e32, m1, ta,ma  # [op1222] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vluxei64.v v1, (s1), v2  # [op1223] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-superseded-vsetvli] [op1224] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li s1, 68480  # [op1225] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add s1, t1, s1  # [op1226] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-vsetvli] [op1227] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vluxei64.v v4, (s1), v2  # [op1228] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vfmul.vv v1, v1, v4  # [op1229] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-superseded-vsetvli] [op1230] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
li s1, 84864  # [op1231] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
add t1, t1, s1  # [op1232] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsetvli s1, x0, e32, m1, ta,ma  # [op1233] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
vsuxei64.v v1, (t1), v2  # [op1234] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:18
    # [peephole-immfold] li t1, 32 folded into the immediate
addi a1, a1, 32  # [op1236] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t2, t2, t0  # [op1237] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 2048  # [op1238] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t2, t0 removed (fused into the branch)
blt t2, t0, .Lchunk22_body  # [op1241] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld t1, 256(sp)  # [op1240] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk22_exit  # [op1241] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-stub] bare trampoline .Lbrc1241_true -> .Lchunk22_body removed
    # [peephole-stub] removed: j .Lchunk22_body
.Lkrcols23.head:  # block krcols23.head
    # [peephole-cmpfuse] slt t1, t0, s10 removed (fused into the branch)
blt t0, s10, .Lkrcols23.body  # [op1243] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
j .Lkrcols23.exit  # [op1243] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-stub] bare trampoline .Lbrc1243_true -> .Lkrcols23.body removed
    # [peephole-stub] removed: j .Lkrcols23.body
.Lkrcols23.body:  # block krcols23.body
li t1, 64  # [op1244] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
divu t2, t0, t1  # [op1245] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
mul t1, t2, t1  # [op1246] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
sub t1, t0, t1  # [op1247] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li s1, 2048  # [op1248] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
mul t2, t2, s1  # [op1249] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
add t1, t2, t1  # [op1250] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li t2, 4  # [op1251] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
mul t1, t1, t2  # [op1252] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
add t2, a2, t1  # [op1253] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-dead-li2] [op1254] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vsetvli t1, x0, e32, m1, ta,ma  # [op1255] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-dead-li2] [op1256] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vmv.v.x v1, zero  # [op1257] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li t1, 0  # [op1258] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
li s1, 32  # [op1259] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-cmpfuse] slt s11, t1, s1 removed (fused into the branch)
blt t1, s1, .Lkrrows24.body  # [op1261] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
j .Lkrrows24.exit  # [op1261] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-stub] bare trampoline .Lbrc1261_true -> .Lkrrows24.body removed
    # [peephole-stub] removed: j .Lkrrows24.body
.Lkrcols23.exit:  # block krcols23.exit
ld t0, 232(sp)  # [op1262] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:24
mulw t2, t0, s4  # [op1263] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:24
ld t0, 240(sp)  # [op1264] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:44
mulw s1, t0, s2  # [op1265] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:44
ld t0, 272(sp)  # [op1266] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:64
mulw a2, t0, s3  # [op1267] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:64
li t1, 0  # [op1268] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op1269] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lbrc1272_true  # [op1272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s9, 256(sp)  # [op1271] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk25_exit  # [op1272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc1272_true:  # [op1272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv s9, a1  # [op1272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk25_body  # [op1272] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lkrrows24.body:  # block krrows24.body
    # [peephole-dead-li2] [op1273] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vsetvli s11, x0, e32, m1, ta,ma  # [op1274] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vle32.v v2, 0(t2)  # [op1275] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vfadd.vv v1, v1, v2  # [op1276] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-immfold] li s11, 1 folded into the immediate
addi t1, t1, 1  # [op1278] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-immfold] li s11, 256 folded into the immediate
addi t2, t2, 256  # [op1280] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-cmpfuse] slt s11, t1, s1 removed (fused into the branch)
blt t1, s1, .Lkrrows24.body  # [op1282] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
j .Lkrrows24.exit  # [op1282] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-stub] bare trampoline .Lbrc1282_true -> .Lkrrows24.body removed
    # [peephole-stub] removed: j .Lkrrows24.body
.Lkrrows24.exit:  # block krrows24.exit
li t1, 4  # [op1283] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
mul t1, t0, t1  # [op1284] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
add t1, s9, t1  # [op1285] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-dead-li2] [op1286] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vsetvli t2, x0, e32, m1, ta,ma  # [op1287] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
vse32.v v1, 0(t1)  # [op1288] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
    # [peephole-immfold] li t1, 32 folded into the immediate
addi t0, t0, 32  # [op1290] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
j .Lkrcols23.head  # [op1291] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:53:11
.Lchunk25_exit:  # block chunk25_exit
ld t0, 256(sp)  # [op1292] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv t1, a1  # [op1293] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lprog_next  # [op1293] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lchunk25_body:  # block chunk25_body
li t0, 32  # [op1294] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-superseded-vsetvli] [op1295] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-li] [op1296] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli a1, x0, e64, m2, ta,ma  # [op1297] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vid.v v2  # [op1298] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vadd.vx v2, v2, t1  # [op1299] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
li a1, 4  # [op1300] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vmul.vx v2, v2, a1  # [op1301] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
li s10, 93056  # [op1302] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
ld a1, 224(sp)  # [op1303] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
add s10, a1, s10  # [op1304] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli s11, x0, e32, m1, ta,ma  # [op1305] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vluxei64.v v1, (s10), v2  # [op1306] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
    # [peephole-superseded-vsetvli] [op1307] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli s10, x0, e32, m1, ta,ma  # [op1308] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vmv.v.v v4, v1  # [op1309] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli x0, t0, e16, m1, ta,ma  # [op1310] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vfncvt.f.f.w v1, v4  # [op1311] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
addw s10, t2, s1  # [op1312] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
addw s10, s10, a2  # [op1313] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli s11, x0, e64, m2, ta,ma  # [op1314] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
    # [peephole-immfold] li s11, 0 folded into the immediate
addi a1, a1, 0  # [op1316] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli s11, x0, e32, m1, ta,ma  # [op1317] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vluxei64.v v4, (a1), v2  # [op1318] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
    # [peephole-superseded-vsetvli] [op1319] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli a1, x0, e32, m1, ta,ma  # [op1320] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vadd.vx v2, v4, s10  # [op1321] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vsetvli x0, t0, e16, m1, ta,ma  # [op1322] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
mv a1, t1  # [op1323] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
mv s10, t2  # [op1324] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
add a1, a1, s10  # [op1325] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
mv s10, s1  # [op1326] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
add a1, a1, s10  # [op1327] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
mv s10, a2  # [op1328] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
add a1, a1, s10  # [op1329] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
li s10, 2  # [op1330] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
mul a1, a1, s10  # [op1331] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
add a1, s6, a1  # [op1332] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
vse16.v v1, 0(a1)  # [op1333] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:54:5
    # [peephole-immfold] li a1, 32 folded into the immediate
addi a1, s9, 32  # [op1335] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addw t1, t1, t0  # [op1336] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
li t0, 64  # [op1337] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    # [peephole-cmpfuse] slt t0, t1, t0 removed (fused into the branch)
blt t1, t0, .Lbrc1340_true  # [op1340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s9, 256(sp)  # [op1339] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk25_exit  # [op1340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lbrc1340_true:  # [op1340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
mv s9, a1  # [op1340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lchunk25_body  # [op1340] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lprog_next:  # block prog_next
add t0, t0, s8  # [op1341] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
j .Lprog_head  # [op1342] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
.Lprog_exit:  # block prog_exit
ld t0, 312(sp)  # [op1343] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
sd t1, 0(t0)  # [op1344] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld ra, 0(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s1, 8(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s2, 16(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s3, 24(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s4, 32(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s5, 40(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s6, 48(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s7, 56(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s8, 64(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s9, 72(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s10, 80(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ld s11, 88(sp)  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
addi sp, sp, 576  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
ret  # [op1345] /home/i_yinzida/compiler-a100-experiment-001/ops/suite/perf/attention_forward_triton.py:20:1
    .size operator_entry, .-operator_entry
    .section .note.GNU-stack,"",@progbits
