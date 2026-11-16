# 跨轮编译优化复盘：脚手架成本、分配器扰动与证明机制（2026-11-16）

- 性质：compiler-design-retrospective 综合分析（人类直接指导）。不改编译器代码、
  不改架构契约、不动引擎状态、不跑新性能实验或回归；lesson 编号从 L17 续
  （L1–L16 见 `matmul/retrospective.md`，本轮只复核不修改）。
- 判据口径（全部记录一致）：**每调用 guest 动态指令数**（校准过的 QEMU 插件，
  稳态差分）。指令数 ≠ 周期 ≠ 板级加速比；QEMU 墙钟仅辅助记录。correctness_only
  验收与 engine gate 状态不受本复盘影响。
- 输入边界：`ops/` 语料与 `chip.md` 仍是唯一必需输入；本文件是派生知识。

## 1. 源与覆盖清单

### 1.1 读取的记录（INDEX.md 全链接 + 用户指定范围）

| 轮次 | 记录 | 状态 |
|---|---|---|
| OPT-2026-11-10-EMIT-PEEPHOLE | INDEX 行（commit 0f84bdc，无独立记录）+ matmul/retrospective.md 对它的记载 | accepted（静态 ~-10%） |
| OPT-2026-11-10-MATMUL-BPACK | `matmul/ROUND.md` + `matmul/candidates/vector-pack/RECORD.md` + baseline/scan/SUMMARY | accepted |
| OPT-2026-11-10-ELEMENTWISE-VMATH-POLY（设计） | `elementwise/candidates/vector-poly/DESIGN.md` + `RECORD.md` + `baseline/SUMMARY.md` | designed→并入 W1 实施 |
| OPT-2026-11-10-UNIFIED-PLAN / UNIFIED-ROUND | `UNIFIED-OPTIMIZATION-PLAN.md` + `unified-round/ROUND.md` | 计划+执行（含 mir-licm 负结果、P3/P5 跳过/回退、W1 spill 回归） |
| DESIGN-ISSUE-mir-optimize | `DESIGN-ISSUE-mir-optimize.md`（W3 提案 + 首次实施负结果） | 提案接受、mir-licm unwired |
| OPT-2026-11-11-K3-A100-ASSEMBLY | `k3-a100-assembly-20261111/`：RECORD/PLAN + lowering/{RECORD,WIDTH_RECORD,APPLICABILITY} + narrow-access/{RECORD,APPLICABILITY} + backend/{RECORD,APPLICABILITY} + validation/REPLAY | accepted（QEMU 汇编口径，2734/2734） |
| OPT-2026-11-14-K3-LOOP-MATERIALIZATION + POST-ROUND-INCREMENT | `k3-loop-materialization-20261114/RECORD.md`（1104 行，含 ss/wli/bsr/x0-dst/zs/守护谓词/store-half/P2/P3b/P3b2/649k 追查全记录） | accepted（逐候选） |
| OPT-2026-11-15-K3-BRANCH-FUSE | `k3-branch-fuse-20261115/RECORD.md` | accepted |
| OPT-2026-11-16-K3-LOOP-ROTATION | `k3-loop-rotation-20261116/RECORD.md` | accepted（rotation 本体 opt-in） |
| 旧复盘 | `matmul/retrospective.md`（L1–L16，不修改，§4 复核） | — |
| 技术层摘要（输入，非替代） | `.zcode/skills/develop-optimization-pass/references/case-library.md` | — |
| 基线摘要 | softmax / matmul / elementwise baseline scan SUMMARY.md、CONTEXT | — |

### 1.2 读取的结构化证据（evidence/ 摘要，原始 per-PC 计数已清除，见 §1.4）

- `k3-loop-rotation-20261116/evidence/probe/{attn-off,on,defer-only,both,rolloff-deferoff,final-default}/metrics.json`
  ——本轮直接复核：off 总量 14,046,374 → on 14,052,006（**+0.04%**，与记录一致）；
  MIR-origin 级类别差 `br -757,760 / brc +773,120`；reload 608,781→605,709（rotation 几乎不动它），
  defer-only 降到 403,469（-34%）——**分配器扰动证据链在现存摘要中可独立复核**。
- `evidence/paired-final/*/metrics.json`（8 case 程序区总量）、`p3b2-metrics/*/`（P3b2 on 侧）、
  `branch-fuse evidence/census/*.json`、各 `*-family-scan/*.summary.json`（1,269/1,269 等扫描汇总）、
  344 个 metrics.json 全部在树。
- 代码定位（当前 HEAD 实存，供 lesson 引用）：`a100c/backend/emit.py:144`
  （`_setter_dst_is_dead`）、`emit.py:252`（`_peephole_branch`）、`emit.py:650-712`（edge-reload
  deferral）、`a100c/passes/mir_optimize.py:133/165/437`（自然环/LICM 机器/rotation）、
  `a100c/backend/allocate.py:673-695`（`_split_value` + block-scoped reload）、
  `allocate.py:843/948`（remat）、`a100c/lower/scalar.py:2274`（`prove_chunk_contiguous`）、
  `a100c/driver.py:142-237`（`loop_const_hoist` 开关进身份）。

### 1.3 排除项（明示）

- 引擎 correctness 轨道的材料（T035 varlen-gather 四 worker 分歧、T043 三角批量
  matmul、PROJECT_STATE/regression 的引擎侧失败清单）：不属于优化记录，未纳入。
- `/tmp` 内一次性工作副本与已清除的探针现场（UNIFIED-PLAN §8 所列
  /tmp/attn_metrics 等）：不可复核，仅以记录文本为据。
- `softmax/candidates/vector-poly/scan/`、`matmul/regression/full-input/` 等已并入
  统一轮证据，同实验派生多报告按一份证据计。

### 1.4 证据不可得清单（绑定前必读）

1. **git 历史重写了两次**，不是一次。链：原始 hash →（`GIT_HISTORY_REWRITE.json`，
   2026-11-11，删 a100c/cache/）→ 中间 hash →（`GIT_HISTORY_REWRITE-2.json`，
   2026-11-16，删 *.log/*.tar.gz/counts dumps/program.o）→ 当前 hash。**只查第一份
   映射会把中间 hash 当成当前绑定而悬空**（本轮实测：817419a 等 10 个第一重写
   目标在当前分支全部 MISSING）。正确绑定示例：51f3c61 → 817419a → **7ef49d6**；
   d87442c → **6d68a55**；0b5656c → **564ccf6**；rotation 轮本体 4503960 → **b0b5b65**。
   关键当前锚（已验证可解析）：K3 assembly 终版 7ef49d6；统一轮终版 aea95f5；
   matmul bpack c3366f2；W1 vmath 34e163c；materialization 0212cd2；ss 46b1aaf；
   wli 8240d9e；bsr b6b6200；x0-dst f0901b4；zs 80ae2b8；guard-pred 6d68a55；
   store-half 0b2d302；branch-fuse 0b4bb5f（基线 57f3c37→659fee7）；rotation b0b5b65。
2. **重写造成了提交坍缩**：至少 c706ebb 与 7557ef2 同映射到 e68ebfa、3ed513e 与
   3896065（W3 声明）同映射到 1487c73。2026-11-11 之前的**逐提交粒度不可靠**；
   各轮 RECORD.md（内容未变，"one REPORT per round is the record"）才是权威载体。
3. **原始 per-PC 计数、日志、tar.gz 证据包、重汇编 program.o 已从历史与工作树清除**
   （REWRITE-2 的 removed_paths；k3-a100-assembly 的 METRICS_RAW_TEXT_EVIDENCE.tar.gz
   亦在其中）。现存证据 = 344 个 metrics.json 汇总 + 记录文本中的数字。后果：
   （a）assembly 轮"逐 PC 双重复读对"只剩记录与 FINAL_PAIRED_METRICS 汇总，无法
   重做逐 PC 联结；（b）branch-fuse/rotation 的 **mv/j 汇编助记符级数字
   （+120,310 mv / -94,720 j）只剩记录文本**——现存 metrics.json 是 MIR-origin 级
   （br/brc/sreload），其净差 +0.04% 可复核但助记符分解不可；（c）P3b2 的 off 侧
   原始数据不在 evidence 树（只有 on 侧 + 记录百分比表）。
4. matmul128/256、gelu/sigmoid-large 在 materialization 轮未测（manifest 无声明 case）；
   统一轮 attention 家族"文档口径 159 与 24+57+78 不符"以 scoped scan 实数为准的
   注意事项仍有效。
5. 多 worker 自旋类计数非确定（按用户要求单独标记，不进结论）；vector 访存字节数
   为模型值。

## 2. Lesson 表（L17–L30）

摘要（详见每条字段块）：

| id | Practice | 一句话机制 | 置信度 |
|---|---|---|---|
| L17 | 坏→条件（架构） | 分配器对 CFG/live-range 形状变化的全局重着色，能把结构性正收益吞成 wash | observed |
| L18 | 好（过程） | 测边际不测机制：同树 off/on 对照 + off 侧字节同一性 | observed |
| L19 | 好（过程/工具） | 小 case 判程序区不判每调用总量（运行时区噪声 ±10-25%） | observed |
| L20 | 好（架构） | 成本类决定层：谁产生谁能修；TIR 看不见 lowering 后成本 | observed |
| L21 | 好（数据结构） | 发射咽喉点的块级缓存是"压力感知共享"的正确形态，优于外提 | observed |
| L22 | 条件（架构） | 值活跃性用 MIR 精确 def-use；物理寄存器死亡用 textual dst-reader | observed（双向） |
| L23 | 好（过程） | accept/decline 计数器是第一道冒烟 + 泛化性测量 | observed |
| L24 | 好（过程） | 造出新 CFG 形状的变换要用自己的形状重推分析不变式 | observed |
| L25 | 坏→修（工具） |画像联结必须按身份键；块归属仪器会误配嵌套 label 区间 | observed |
| L26 | 好（架构） | 可证合取的编译期结构谓词可整体删除运行时证明机器 | observed |
| L27 | 坏→修（伸缩性） | peephole 自身渐近复杂度是正确性包络的一部分（case 预算贴着最重 case） | observed |
| L28 | 条件（判据） | 同指令数替换在 QEMU 代理指标下显示 0%（判据盲区，已知且枚举） | observed |
| L29 | 好（验证） | 改变调用结构的优化要立刻跑最宽扫描（潜伏 miscompile 由无关副作用掩盖） | observed |
| L30 | 坏→关闭（架构） | 分配器插入代码可使 MIR-dead 值运行时存活；不建模它的死性证明不可靠 | observed |

### L17 分配器扰动（§3.1 详述）

- **Practice**：坏→条件（架构）。当前分配器 = 逐轮着色 + 失败即 spill（victim 选
  **最常用** live value，一次缓解所有交叉点）+ 每用前 reload（→bsr 修）+ 每值一轮
  常量 remat（64 轮上限）+ 分支前 reload 摆放（→edge-defer 修）。
- **性质与机制**：任何改变 CFG/live-range 形状的变换触发全局重着色；着色没有
  稳定性项，无关值的颜色可以全部漂移，代价以 mv/额外 reload 形式落在指令数上。
- **证据**：rotation attention j 类 -94,720/call vs mv +120,310，净 +0.04%（默认
  OFF 的唯一 blocker；`k3-loop-rotation-20261116/RECORD.md` 谨慎性字段）；P3b 首
  测 attn -0.98% / matmul16 +2.51%（同一单用途 AVL 常量类，无结构门可分）；
  P3b2 在演化树上更差（softmax +2.05%，DEFAULT OFF 二次确认）；wli 的
  softmax_log +0.86%（2 寄存器 live range 触发 split：+1,024 branches/+768
  vsetvli 对 -768 vec-arith，已发货并记录）；W1 spill 回归类（linear-dropout
  +9.1%、naive_attn +13.7%）；mir-licm log_softmax_linear +8.1%。
- **边界**：不是不可修缺陷——四个代价机制里的三个已在不碰着色的前提下修掉
  （bsr：reload 1.18M→728k；edge-defer：683k→486k scalar-load 且解锁 fusion；
  块级缓存直接避免制造压力）。不可约部分只剩"重着色本身"（rotation 的 +120k mv）。
  低压力 case 结构赢直接兑现（softmax -0.58%、synth -0.37%）。
- **置信度**：observed（多轮、两个家族、两类树）。
- **后继动作**：见 §3.1 的接口清单（live-range 计账、着色稳定性度量、coalescing
  提示、增量着色提案）。当前树的止血法则：**任何形状变换的 profitability 字段
  必须携带含分配扰动的实测 NET，默认跟随 NET**。
- **Pass 影响**：rotation 默认 ON、P3b 类外提、phi-coalescing（P3）全部被此
  lesson 门控；不修则这三类变换只能 opt-in。
- **Validation**：最小验证 = 在 rotation 的 8-case 配对集上，对照读
  `program_region.opcodes_per_call` 的 mv/j 类别差与 `spill_traffic`（现存
  metrics.json 即可，无需原始计数）。

### L18 测边际不测机制

- **Practice**：好（过程）。**Evidence**：rotation（结构赢、净 wash、opt-in）；
  branch-fuse softmax-inner ±~1% 噪声包络（off 侧自身 8,349→8,321）；P2 的 amax17
  "-15.8%" 被 on/off 程序字节同一（1218 条指令零 diff）证为噪声离群（复测
  ±0.7% 带内）；off 位与基线字节同一性（BASE→OFF = 恰好 231 处 x0 重写 + 183
  行删除 li）让对照自动可信。**边界**：效应量小于噪声包络的 case 报"带内"，
  结构类别差（branch 类 -29.2% 等）仍然可判。**置信度**：observed。
  **后继动作**：保留为标准件。**Pass 影响**：所有轮的判定基础。**Validation**：
  每个新规则在配对集上重跑一次 off/on。

### L19 程序区判定

- **Practice**：好（过程/工具）。小 case 每调用总量携带 ~500-600 op 运行时派发
  底座 + ±10-25% 运行时区噪声带；**程序区计数是确定性的**。**Evidence**：
  同一程序 sin16 测得 1069 vs 1327、amax17 985 vs 1170；softmax16-f32 "+1.34%
  回归"在程序区实为 **-13.05%**；此后所有配对表（ss/wli/x0d/zs/gp）改用程序区
  总量，全部头条结论复验更强。**边界**：跨轮对比时注意 materialization 轮早期
  表格是每调用口径。**置信度**：observed。**后继动作**：小 case 一律读
  `program_region` 字段。**Pass 影响**：无直接影响，是判定质量前提。
  **Validation**：读两个现存 metrics.json 的 `runtime_region_per_call` 波动即可确认。

### L20 成本类与层可见性（§3.2 详述）

- **Practice**：好（架构）——旧 L5 的升级版。**性质与机制**：85-95% 每调用指令
  是编译器自产脚手架（统一计划 §1.1；最极端 flash_varlen f16：953k 条中 IME
  320 条 = 0.03%）；TIR pass 对其 fired=0（成本在 lowering 之后产生），emitter
  peephole 只能删块内静态重复；**mir-optimize 阶段现在存在**（契约已修），但其
  第一个 pass 仍被 L17 门控——层对了，profitability 还需要压力感知。
- **证据**：成本类→修复层对照表见 §3.2（每行有轮次与数字）。
- **边界**：反向类别错误同样存在：emitter 做控制流敏感优化的边际已尽（(A) 轮
  失败的跨块 vsetvli 传播与载入前移，matmul/retrospective 与(A)关系节）。
- **置信度**：observed。**后继动作**：新优化先问"成本在哪一层产生、该层拥有
  哪些事实"。**Pass 影响**：见 §3.2 表。**Validation**：任一新候选先跑
  `stage.passes` 计数（TIR fired=0 类）与 origin 归因，再决定层。

### L21 块级缓存优于全局外提

- **Practice**：好（数据结构）。**机制**：发射咽喉点的 per-block sconst/lane-index/
  splat 缓存 + 精确 vsetvli 去重，把"共享"限制在块内——live range 保持块局部，
  不跨循环扩 GPR 压力，故不触发 L17。**Evidence**：统一轮 W1 的 spill 回归在
  52b9ded 全部反转（linear-dropout 15.33M→7.39M，较 W1 前净 **-51.8%**；
  log-softmax-linear -51.2%；naive_attn ≈-65%）——记录原话："这些缓存实际上
  就是那轮要求的压力感知共享"；materialization 轮 attention -19.9..-21.7%、
  matmul -10.7..-18.4%、softmax97 -6.5..-10.9%。**边界**：块内共享消不掉跨块
  重物化（li 4/li 2048 的每迭代 remat 是分配器决策，见 §7 的 sconst 判决）。
  **置信度**：observed。**后继动作**：保留；后继编译器把"发射期块级 Context
  缓存"作为标配。**Pass 影响**：sconst/vsetvli 类的正解形态。**Validation**：
  现存 famscan/bsr metrics 的 sconst/vsetvli 类别差。

### L22 证明机制的两层规则（§3.3 详述）

- **Practice**：条件（架构）。**值**的活跃性 → MIR 精确 def-use（operands +
  br/brc edge args）；**物理寄存器**在最终流上的死亡 → textual dst-reader
  （保守偏置）——它能看见分配器插入的 remat/reload 读者，MIR-liveness 不能。
- **证据**（双向）：branch-fuse 首版文本读数普查 fired=0（分配器复用比较的物理
  寄存器使"无文本读"几乎永不成立）→ 换 MIR def-use 后 31,634 次融合 0 拒绝；
  x0-dst 反向：MIR-dead 的 vsetvli dst 在运行时被读（MIR 层不可见，见 L30），
  textual 扫描的 superseded-setter 反而安全。已关闭的四个洞：`\b` 不匹配点号
  前缀 label（branch-fuse，计数器秒级暴露）；vsetvli 先查 dst 写后查 AVL 读
  （rd==rs1 时 avl 读被误判死，25 LAUNCH_FAIL）；通用分支只匹配首个寄存器出现
  （`slt t0,t1,t0` 的 rs2 读被漏，9 LAUNCH_FAIL + 6 TIMEOUT）；AVL-reuse 读者
  检查（x0-dst 轮补上，关闭 superseded 证明的潜伏洞）。全部修复收敛到共享
  helper `emit.py:144 _setter_dst_is_dead`。
- **边界**：textual 证明的洞是可枚举类别（读序、匹配范围、label 边界、跨指令
  读者），不是随机错误；但每次新规则接入仍要先假设有洞，靠 smoke 的
  LAUNCH_FAIL 暴露。**置信度**：observed（双向各有多例）。**后继动作**：
  见 §3.3 末（给分配器插入代码一等 IR 表示的建议）。**Pass 影响**：setter
  规则族（superseded/x0-dst/zero-splat/dead-li）共享此证明。**Validation**：
  新洞类别出现时的判据 = smoke 的失败签名（LAUNCH_FAIL vs MISMATCH vs TIMEOUT）。

### L23 计数器与 accept 类

- **Practice**：好（过程）。**Evidence**：branch-fuse 全拒绝计数器秒级暴露 regex
  bug；语料级 census 2,118 artifact 中 99% fire、0 compare 拒绝；guard 谓词
  accept 类 52/990（恰是整个 attention 家族）、decline 类实测 4,459 小除子位点
  /85 算子（非猜）；store half **0/993** 零 accept 且原因被追（computed
  broadcast+broadcast 偏移、真非连续瓦片）——机器保留接线、零点如实记录；
  P2 的 accept 几何发现（manifest 1 chunk/程序 → 拆分净负）。**边界**：accept
  类是语料性质不是规则缺陷；新语料下要重测。**置信度**：observed。
  **后继动作**：每条新规则带 Counter 进 pass stats。**Pass 影响**：所有
  emission/lowering 规则。**Validation**：一次 family scan 的直方图。

### L24 新 CFG 形状自审

- **Practice**：好（过程）。**Evidence**：rotation 的自环暴露自然环构造的潜伏
  bug（回边 source==target 时教科书前驱走查吞掉外部入口）；MIR verifier 的
  witness 测试证明 load-bearing。**边界**：— 。**置信度**：observed。
  **后继动作**：每个首创形状在 test 里重推分析不变式。**Pass 影响**：
  mir-optimize 阶段。**Validation**：`test_mir_passes.py` 的 witness 用例。

### L25 画像联结的键纪律

- **Practice**：坏→修（工具）。**Evidence**：pc→MIR 联结曾按 DUMP 位置键控而
  op.index 既非位置（分配器插入 ~500 个 index=-1）也非唯一 → 幻觉表
  （vslidedn=1.31M vs 真实 vmv.x.s=149,505）；修复 = `; op=<index>` 注解 +
  分配后 renumber + 身份键选择（driver 与 factory 双管线）；649k 追查的最终
  解析同样证明**两个块归属仪器都把嵌套在 chunk9_body label 区间内的 guard
  子块误配给 chunk9_body**（MIR-dump 头 regex 与汇编 label-span 提取双双中招）。
  **边界**：修复前的一切 origin/opcode 表不可信（每调用总量与原始 per-PC 数
  一直正确）。**置信度**：observed。**后继动作**：身份键 + rid 注解为唯一
  可靠形式；块归属仪器必须处理嵌套 label。**Pass 影响**：无直接影响，
  是观测链可信前提。**Validation**：联结表与原始 per-PC 计数逐类对账
  （vextract==vmv.x.s==149,505 那次的判据）。

### L26 编译期结构谓词删除运行时证明

- **Practice**：好（架构）。**机制**：性质的可证合取全部静态可知时，用直接形式
  替换"运行时证明 + 分支 + 慢路径"；decline 类实测而非猜测。**Evidence**：
  `prove_chunk_contiguous`（`scalar.py:2274`）三合取（T033 ==1 折叠后的
  sdiv/srem 单位列系数形状、C1 % vl == 0、基步 == vl）→ 直接五操作码 masked
  load：attention-f16 **-23.50%**（ngl 块 108→0；超越 12-15% 估计上限因冷慢
  路径乘执行次数）、flash_decode **-14.15%**；masked-tails witness 直接锻炼
  新形式。**边界**：谓词只消费前端/lowering 自有的事实树；行宽非 vl 倍数的
  kernel 保留运行时 guard（located fallback，非拒绝）。**置信度**：observed。
  **后继动作**：保留模式；后继把"结构谓词 + 实测 decline 类"作为标准配方。
  **Pass 影响**：guard 类全部（load 已用、store 零 accept 待新 kernel）。
  **Validation**：decline 直方图 + paired 表。

### L27 peephole 渐近复杂度 = 正确性包络

- **Practice**：坏→修（伸缩性；强化 L16）。**Evidence**：branch-fuse 首版
  O(branches×lines) 参照物重扫，chunk_gdn2 [17]（~480 分支 / ~40k 行）+25s，
  两个预算边缘 case TIMEOUT（164.5→190.0s，修复后 162.9s，同码）；rotation 轮
  无条件 verify_module +8.5s 同样被 HEAD 配对计时抓住并修；终局：G6 冷编译
  扫描 all-PASS（2,116 identities / 0 over-budget / 最慢 529s < 600s，COMPILE_
  CENSUS.json）。**边界**：case 预算就坐在最重 case 的编译时间上——这是语料
  性质不是阈值选择。**置信度**：observed。**后继动作**：任何新流扫描规则
  先在最重 identity 上配对计时；编译预算回归门已是声明检查。**Pass 影响**：
  所有 emitter 规则。**Validation**：一次 `time` 配对（记录里的命令）。

### L28 代理指标盲区

- **Practice**：条件（判据）。同指令数替换显示 0%：P3 块边界 join 中继
  sd/mv/ld → mv/mv/mv（3 条对 3 条；真硬件 2 周期差；正确修法是分配器
  phi-coalescing）；P5 LMUL-m2 在 P1 之后测得 ~零并回退（估计形成于 profile
  变化前）；乘法→移位类同。**边界**：判据扩展到周期级/板级前这类变换一律
  不排期；也不把 0% 说成"无收益"。**置信度**：observed。**后继动作**：
  记录在案，等判据扩展。**Pass 影响**：P3/phi-coalescing 的动机保留。
  **Validation**：需要板级 pack（当前无）。

### L29 改调用结构后立即宽扫

- **Practice**：好（验证）。**Evidence**：W1 去掉 vmath 暴露了 0f84bdc 起潜伏
  的 emission peephole 误编译（vsetvli rd 是 vl 不是 avl；softmax_kernel_inner
  48 个未写输出；vmath 的 caller-saved clobber 强制的 reload 一直掩护它）——
  一次 family scan 内暴露。**边界**：单测矩阵无此覆盖。**置信度**：observed。
  **后继动作**：改变调用/副作用结构的优化，family scan 提到最前。
  **Pass 影响**：W1 类。**Validation**：已在记录中发生。

### L30 MIR-dead ≠ 运行时 dead

- **Practice**：坏→关闭（架构）。**Evidence**：x0-dst 首版把 MIR-dead 的 vsetvli
  dst 写 x0，14/17 smoke 崩（MISMATCH + SIGSEGV），MIR 不变、allocated MIR 无任何
  读者、emitter op trace 只有 3 个"读"全是 branch 边并行 move 的伪迹；op-index
  奇偶 bisect 四个半集**全部** mismatch——系统性不健全；疑点收敛到 spill/restore
  的 vsetvli x0,x0 区域舞步（MIR liveness 与 op 流都看不见）。方向关闭，bisect
  工件保留；x0-AVL 类零收益按构造排除。**边界**：textual dst-reader（L22）恰好
  覆盖此类（它扫最终流上的真实读写）。**置信度**：observed（机制未定位，
  现象定位）。**后继动作**：重启必须从 trace 开始而非文本 diff；后继给分配器
  插入代码一等表示。**Pass 影响**：所有依赖"死值"的发射期重写。**Validation**：
  bisect harness（A100C_X0DST_MASK）可复现。

## 3. 三条综合轴

### 3.1 分配器扰动：设计性质还是可修缺陷？

**结论：两者都是——四个代价机制里三个是可修（且已修）的实现缺陷，剩下的
"无稳定性项的全局重着色"是当前分配器架构的设计性质；它不是普适定律，而是一组
可用接口消解的耦合。**

机制分解（`allocate.py` + 各轮记录）：

| 代价机制 | 实例证据 | 处置 |
|---|---|---|
| victim 选最常用值 + 每用前 reload | attention 1.18M reload，946k 集中在 slot 232（ws 基址，chunk9/18 每迭代 5-6 次） | **已修**：block-scoped reload（def-free 块一次 reload；reload -38.6%、spill store 37.4k→4.6k、分配决策字节不变） |
| 分支前 reload 摆放 | 每热迭代 1 次 load，且插在 compare 与 branch 之间挡住融合 | **已修**：edge-reload deferral（发射层；scalar-load 683k→486k、scalar-arith 6.27M→5.94M，一个摆放修解锁两个优化） |
| 每用常量 remat（每轮一值） | li 4=385k、li 2048=301k/call | **部分**：x0-dst/zero-splat 消掉可消的；其余判决为结构性（§7） |
| 全局重着色无稳定性项 | rotation mv +120,310 抵消 j -94,720（净 +0.04%）；P3b/wli/W1/mir-licm 的两例 | **未修**——rotation 默认 ON 的唯一 blocker |

判定"设计性质"的依据：着色是全局优化，任何局部形状变化都可合法地重排全部
无关颜色；当前实现没有任何机制惩罚"与旧着色的差"。判定"可消解"的依据：
（a）低压力 case 上结构性赢直接兑现；（b）三个已修机制表明发射/摆放层能救回
分配决策看不到的动态代价；（c)所有回归都是 ±个位数百分比、可配对测量、可归因
到类别（mv/branch/vsetvli），不是不可复现的混沌。

**下一代需要的接口（按杠杆排序）：**

1. **live-range/压力计账暴露给 profitability**（分配器拥有的分析，lowering/pass
   消费）：P3b 的记录方向——外提前对每循环算跨循环 GPR live-range 预算，自限。
   这是把 mir-licm/P3b 从"测两次负"变成可设计的唯一记录在案的途径。
2. **着色稳定性度量进测量契约**：配对协议把 on/off 的类别差（mv vs j vs
   vsetvli vs reload）作为一等输出（现存 metrics.json 已具备，只差写进规约）——
   让"结构赢、着色输"永远被分离呈现，而不是事后从总量猜。
3. **coalescing 提示 / phi 参数同寄存器偏好**：P3 的记录（block param 与其
   incoming arg 拿不同物理寄存器 → sd/mv/ld 中继）；在指令数判据下 0 收益
   （L28），但它是 rotation 扰动类 mv 的同族根源，实现后两类一起受益。
4. **（提案，未验证）锚定式增量着色**：形状变化时以旧分配为初值重着色，只接受
   改进；把"扰动"从免费变成显式代价。标注为 proposal——动机（L17）充分，
   机制未测。
5. **分配器产品的摆放权下放发射层**：edge-defer 已示范；后继把"插入代码的
   摆放"明确为发射层职责而非分配层事实。

**约束声明**：以上全部在指令数代理下论证。真硅上 taken-branch 与 mv 的代价
比不同，rotation 的真实边际可能更正——但不可从 QEMU 指令数换算，板级结论
需要板级 pack。

### 3.2 成本类与层可见性：优化落在哪一层

| 成本类（峰值实测） | 产生层 | 正解层与轮次 | 错层证据 |
|---|---|---|---|
| vmath 逐元素 libm（softmax-f16 84.2%+PLT 5%；erf/gelu ~89%） | emit 展开 vmath op | **lowering**（W1 多项式，median -76.8%/-87.8%；sin/cos P7 -73.4%） | TIR 看不见（常量折叠已在 lowering 前）；emit 改不动调用结构 |
| sconst 块内重物化（15-27%） | lowering 循环体合成 + 分配器 remat | **lowering 块级缓存**（L21）+ **emitter**（x0-dst -0.94%、zero-splat -0.33%） | MIR 外提两测皆负（mir-licm/P3b/P3b2）；TIR fired=0 |
| vsetvli 区域 churn（7-15%，后 18%） | lowering 混合宽度转换 + 区域不跨块不变式 | **emitter**（去重/superseded-setter -5.00%）+ **lowering**（wli -3.64%，区域集数本身减少） | 跨块外提被 MIR 不变式挡；region-scheduler 重构是设计级未做项 |
| reload/remat 流量（attention 1.18M；2-10%） | 分配器 | **allocate 摆放**（bsr -3.75%）+ **emit 摆放**（edge-defer） | — |
| 分支控制（attention 1.32M=8.4%；softmax-inner 至 87.8%） | 发射器 per-edge move + 计数循环头 | **emitter**（branch-fuse -1.78..-4.45%，语料 40,216 stubs + 31,634 融合）+ **MIR**（rotation，opt-in） | — |
| 守护式窄访存机器（attention 18.4%=3.80M） | lowering 的运行时连续性证明 | **lowering 编译期谓词**（guard-pred -23.50%/-14.15%） | store 侧零 accept（语料性质） |
| 地址乘法树/每访问整树重建（8-15%） | lowering | **lowering**（B-pack vlse -30.6..-79.1%、P1/P1b peel 旗舰 -84.6%、addr-CSE -3.13%、K 指针递归） | — |
| operator_entry 派发骨架（小 case 10-15%；attention 4.4%=1.05M） | 原生运行时 | **runtime**（word-wide repeat loop -20% 已做；池派发剩 diminishing returns） | 非编译器 codegen 面 |
| 每迭代谓词对（matmul k64 73,728 slt+bne/call） | 计数循环界已知仍每迭代判 | **MIR rotation**（j 类 -94.7k/call，被 L17 门控） | — |

规律：**修在产生成本的那一层，用那一层自有的事实**（lowering 拥有 staging/区域/
地址/谓词的结构知识；分配器拥有 liveness 与压力；发射器唯一拥有分配后的物理流
+ 模块级 MIR def-use）。两个方向的反面教材都已实测：TIR pass 对脚手架 fired=0；
emitter 做控制流敏感重构边际已尽（(A) 轮两个禁用的失败尝试）。mir-optimize
阶段的建立证明第三条路（lowering 与 legalisation 之间的 MIR 循环 pass）在契约
上是可行的——但它只在"分析能看见、分配扰动可承受"时兑现（rotation 的谨慎性
字段是范本）。

### 3.3 证明机制复用

见 L22/L25/L30 的合并规则：

1. **值级**（这个 vreg 还有几个读者？）→ MIR 精确 def-use（operands + edge
   args）。发射器已经持有它；textual 读数普查在此级别几乎永不成立（寄存器
   复用）。
2. **物理级**（这个物理寄存器在最终流上死了吗？）→ textual dst-reader
   （块内有界、保守偏置、任何 label/分支/未建模指令即保守）。它恰好覆盖
   分配器插入代码（remat/reload 读者）——x0-dst 的 MIR-deadness 正是栽在这。
3. **洞类别已枚举四类**（L22），全部修在共享 helper；新规则接入默认假设有洞，
   靠 smoke 失败签名暴露（LAUNCH_FAIL=证明洞；MISMATCH=语义洞；TIMEOUT=
   渐近洞——L27）。
4. **accept/decline 计数器是证明层的第一道冒烟**（L23）：全拒绝 = 证明有 bug
   的最快信号；accept 类直方图 = 规则实际匹配面的测量。
5. **编译期结构谓词的可复用条件**（L26）：每个合取在编译器自有事实树上可证
   （T033 折叠、sdiv/srem 形状、C1%vl、步长），decline 类可实测成表，fallback
   是 located 而非拒绝。这是"运行时证明机器"类的通用替代配方。
6. **联结与仪器**（L25）：身份键 + rid 注解；块归属必须处理嵌套 label——两个
   独立仪器在同一 case 上以同一方式误配，是"工具结论要交叉验证"的实证。

## 4. 旧 lesson（L1–L16）的新证据复核

| 旧 | 结论 | 新证据与链接 |
|---|---|---|
| L1 逐指令 IR 溯源 | **supported，加一条精化** | pc→MIR 联结零编译器改动建成并全程使用；但联结键必须身份化（L25：位置键产生幻觉表），溯源注释按"序列首 op"有相邻噪声的边界也被 join-repair 实证 |
| L2 repertoire 表驱动 | **supported** | W1 多项式全部走既有形式（emit.py 零改动）；vlse 行经通用模板；branch-fuse/rotation 无 repertoire 变更 |
| L3 开关进身份 | **supported，例外类已实证** | 其后每个候选照办（VMATH_LIBM/BRANCH_FUSE/WIDE_LANE_INDEX/EDGE_RELOAD/MIRPASS_PRED/CHUNK_MASK_SPLIT/LOOP_CONST_HOIST）；x0-dst 轮记录到反例教训：**实验性开关不进 cache key 会静默命中坏 artifact 的缓存**（bisect 首次实验作废的原因） |
| L4 否定结论绑探针范围 | **supported，正向反例已出现** | guard 谓词把"必须运行时证明"的假设删掉 18.4%——正是"画像命中'被声称不可能'的路径先复检探针/证明覆盖"的实践；strided 探针故事未变 |
| L5 TIR 看不见 lowering 后成本 | **supported；建议的 MIR 阶段已建，但收益预测需修正** | mir-optimize 阶段经 DesignIssue→契约修订落地（L5 自己提的路线被执行）；其首个 pass 净 +0.05% opt-in——层的判断对，profitability 被 L17 修正 |
| L6 仿真器缺陷类入目标模型 | **supported** | vmv.v.i/x @e64/m2 SIGILL 被 W1 序列避开；x0-AVL SIGSEGV 类被 bisect 定位并按零收益排除 |
| L7 标量回退乘法重建地址 | **limited**（无新直接证据） | 回退路径非热点；块级基址共享（9343cef）与 addr-CSE 间接覆盖该类；~14→8-9 的原始估计未单独复测 |
| L8 --repeats 差分 + 确定性计数 | **supported，已硬化** | L19 的程序区复验是其直接延续；每轮配对证据都依赖它 |
| L9 单一发射咽喉点 | supported | branch-fuse/rotation 的全部发射期规则单点后置 |
| L10 witness 一等公民 | supported，含如实记录的空洞 | stage-barrier witness 的 pre-existing 不敏感（两次轮记录，与 off 位字节同一性无关）；masked-tail "CLI 返回 0"咨询级限制（assembly 轮）——空洞被记录而非声称 |
| L11 双 lowering 构建器栈 | 无新证据（未复检） | 语料仍只走 composed 路径；保持原判 |
| L12 无成本感知 remat/reload | **supported，修复形态已到** | L21 缓存 + bsr + edge-defer 即成本感知形态；victim/最常用值的错配被诊断并修 |
| L13 全树地址重算 | supported | addr-CSE、wli、guard 谓词、指针递归多面攻击该类 |
| L14 缓存键全依赖 | supported | L3 例外类同 |
| L15 自包含运行时协议 | supported | repeat-consistency 每轮在用；运行时自身成为优化对象（word-wide loop） |
| L16 编译时间无预算监控 | **supported，已落地为声明检查** | branch-fuse 事件（L27）实证风险；G6 冷编译扫描 all-PASS 关闭该问题（529s<600s） |

无 contradicted 的旧 lesson。两条 limited/无新证据（L7/L11）如实标注。

## 5. 下一代设计建议（按优先级；均区分机制与约束）

1. **分配器接口三件套**（L17；compiler-independent 机制）：live-range/压力计账
   分析（供 profitability 消费）+ 着色稳定性度量（配对协议一等输出）+
   phi-arg coalescing 提示。最小验证：压力感知自限的外提原型在
   matmul16/attention 对上测两向；coalescing 用 P3 的 join-中继类做指令中性
   （code-quality）验证，周期收益留给板级判据。
2. **发射咽喉点块级缓存为标配**（L21；机制独立）：块内 (value,type)/(index,vl)/
   (bits,region) 缓存 + 精确区域去重（config AND avl 同才可合并）。最小验证：
   任何新后端移植后跑 sconst/vsetvli 类别差。
3. **结构谓词层命名化**（L26；机制独立，谓词内容目标相关）：结构谓词 +
   decline 计数器 + located fallback 作为一等模式（contiguity/alignment/unit-
   stride/单元系数……）。最小验证：guard 谓词的移植配方（三合取 + decline 表）。
4. **分配器插入代码的一等表示或读者接口**（L30/L22；机制独立）：让 deadness
   证明查询健全模型而非 paranoid 文本扫描。最小验证：x0-dst 的 bisect 类在
   新模型下应可判定（能解释 4 个 60-重写子集全崩的原因）。
5. **编译预算回归门**（L27/L16；流程）：已在当前项目落地（G6 扫描），后继
   保留为声明检查而非事后补。
6. **证明双轨制**（L22；机制独立）：值级 MIR def-use、物理级保守文本扫描，
   共享 helper 收敛洞修复——作为后继 emitter 的合同条款。
7. **目标模型维护规则**（L4/L6；K3/QEMU 约束）：否定断言必须引用探针范围与
   版本；缺陷类按指令形态分类入表。QEMU 特有约束（SIGILL/SIGSEGV 类、BF16
   IME format-control gap 未验证、QEMU 非板级时序模型）不得泛化为目标事实。
8. **单一 lowering 构建器栈**（L11；维持原判，无新证据但风险不随时间减少）。

未证事项：锚定式增量着色（§3.1.4）是 proposal；region-scheduler 重构/
staging 往返消除（softmax W4/W5 类）是设计级方向、无实施证据。

## 6. Pass 复用清单

### 6.1 值得移植（含移植前提）

| 变换 | 源记录 | 语义前提 | 分析依赖 | 顺序约束 | 缺失能力 |
|---|---|---|---|---|---|
| 发射期分支控制简化（bare-stub 消除 + compare+branch 融合 + walk-back） | OPT-BRANCH-FUSE + rotation walk-back | 空搬移边经 trampoline；比较值单读者；相邻性 load-bearing | 模块级 def-use（operands+edge args）；发射流索引 | 在既有 `_peephole` 前（状态 reset 使二者可交换） | 目标常数仅 CB ±4KiB 范围守卫（4 字节/行保守界） |
| edge-reload deferral | OPT-LOOP-ROTATION | reload 只读 spill 槽（位置无关）；fresh-vreg-per-block 使 live range 只缩 | 块尾 MIR 扫描 + 终结器 arg 表 | 发射期（brc arm 内） | 需 spill-slot 载入形式与"插入 reload 的 fresh-value"性质（或等价使用局部性证明） |
| 块级物化缓存 + 精确 vsetvli 去重 | OPT-LOOP-MATERIALIZATION | config AND avl 全同才可合并；x0-AVL 形式仅 avl≥VLMAX | 发射 Context 的活跃区域跟踪 | 发射咽喉点 | avl 常量经 const 缓存解析（不同造法的同值 avl 也能合并） |
| 编译期连续性谓词 + 直接 masked unit load | OPT-...-POST-ROUND-INCREMENT（gp 段） | 三合取（sdiv/srem 单位列系数形状[经 ==1 折叠]、C1%vl==0、基步==vl）；masked 无访问默认；decline=located fallback | 前端/lowering 的偏移 TIR 树 | lowering 的 `_lower_load/store` narrow 分支（strided 形式之后） | 无 |
| setter 规则族（superseded/x0-dst/zero-splat/dead-li） | 同上（ss/x0d/zs 段） | 物理寄存器死亡的 textual 证明（含 4 个已关洞） | 最终流扫描 | 发射 peephole；`_setter_dst_is_dead` 共享 | L30 的健全模型（后继改进点） |
| MIR 循环旋转（mir-loop-predicate） | OPT-LOOP-ROTATION + DESIGN-ISSUE | 单后边/唯一 preheader/头仅条件计算/false-args 可替换/零趟安全由 preheader 守卫保 | 自环安全的自然环分析 + 支配树 | **lowering 之后 legalisation 之前**；profitability 必须带实测 NET | 分配器稳定性（L17）——默认 ON 的前提 |
| block-scoped split reload | 同上（bsr 段） | def-free 块内一次 reload 观测等价 | def-use 链 | 分配器内（`_split_value`）；对下游无失效 | 无 |
| vmath 向量多项式族（exp/exp2/log/log2/erf/floor/sin/cos） | W1 + P7 + elementwise DESIGN | (fn,sew) 结构分派；全域守卫 + libm 回退开关；f32 逐 op 序列模拟过容差 | 无 pass 级分析 | lowering 内（sqrt/rsqrt 早退后） | 系数推导与 host 端严格模拟脚本（fit_math_coeffs.py 可移植） |
| 宽 staging lane index | 同上（wli 段） | 标量核 A003（i32 值在 64 位寄存器符号扩展存活）；EEW/EMUL 翻倍精确 | 无 | lowering 的两台 staging 机器 | join-selector 区域须随索引类（18-case fht/complex_pack 教训） |
| IME B 打包 vlse 化 | OPT-MATMUL-BPACK | 均匀字节步长 + 受护栏计数 + 预零填充连续 staging + esz 对齐 | 无 | lowering pack 决策处 | 目标跨步形式执行证据（探针门） |

### 6.2 负结果防重试清单（重启条件随附）

| 负结果 | 证据 | 重启条件 |
|---|---|---|
| mir-licm 无界外提 | softmax -2.5% 但 log_softmax_linear +8.1%；~100 常量/preheader 是收敛炸弹（64 轮 cap，一轮一值 remat） | 压力感知设计（live-range 计账或多用途常量限定）；机器保留在 mir_optimize.py |
| P3b capped hoist（两次净负） | 首测 attn -0.98%/mm16 +2.51%（不可分）；四候选树复测更差（softmax +2.05%）；演化树升高压力使赢面缩小 | 同上；且换树后必须重测（第二次比第一次更负） |
| x0-AVL setter 重写 | bisect 定位 SIGSEGV 类；零收益按构造（该类不携带 avl li） | 关闭；除非 spill-restore 交互被 trace 解释 |
| x0-dst（MIR-dead vsetvli dst→x0） | 4 个 60-重写子集全崩；机制未定位（L30） | 从 trace 重启，不从文本 diff；bisect 工件在 a100c/cache 保留（970a8e53…） |
| P5 LMUL-m2 整体倍增 | P1 后 chunk 循环仅 ~2%，测得 ~零且有压力风险 | 判据到周期级；或按 case 压力选择（元素宽度选择的反向版本） |
| P3 join 中继寄存器交换 | 指令数 0 收益（3 对 3） | phi-coalescing 实现后该类自动消失；或周期判据 |
| P2 chunk-mask 拆分 | manifest 几何 1 chunk/程序：+0.3..+1.5% 小 case | 多 chunk/程序的 shape 出现（clamp 的原始动机场景） |
| store half（守护谓词存侧） | 0/993 零 accept，原因已追（computed broadcast+broadcast、真非连续） | 新 kernel 带连续 staged store 时自动获益（机器保留接线） |
| C8 二维仿射形式 | profiled case 上走行已非成本（~0）；需 chunk/行对齐分析才可取 strided 形式 | 该分析落地后 |
| (A) 轮跨块 vsetvli 传播 / 载入前移调度 | 禁用留在代码中 | region 不变式重构（设计级）之后 |

## 7. 对下一轮优化的直接输入

### 7.1 open leads 状态（含已被后续证据关闭的）

| 记录收尾时的 lead | 当前状态 |
|---|---|
| 分配器稳定性 = rotation 默认 ON 的 blocker（attention +101k mv 对 -94.7k j 赢） | **仍开放，第一优先**（§3.1；edge-defer 已兑现低压赢面：默认配置聚合 -1.88% 零回归） |
| ~649k/call reload 边界（split 后 1 次 reload、最终 MIR 3 次的"未解释行为"） | **已解决，非缺陷**（4d346d4/当前 90ca473 段）：r9/r10 是 guard 子块的 block-scoped reload，块归属仪器误配；649k = guard 机器自身每块成本。随后 guard 谓词把 attention 家族的 ngl 块 108→0，reload 728k→609k，rotation 轮加 edge-defer 后现存 metrics 读数 ~403k。**case-library 的此条 open lead 已过时** |
| operator_entry 骨架 10-15% 未归因 | **部分归因**：52b9ded 实测 1,048,064/call=attention 的 4.4%（main 198k、loader 55k）；小 case（~2.2k 中的 ~600）占比高；word-wide repeat loop 已拿走便宜的一半；池派发（wake/handoff）是 diminishing returns 的共享面。**次优先以下** |
| 结构性 sconst 质量（li 4=385k、li 2048=301k） | **判决已交付**：两者均已被块缓存共享，每迭代 remat 是分配器决策；代数杠杆不存在（x4 是索引访问的语义字节尺度、界是逐迭代 load-bearing）；外提=P3b 两测皆负。该类在当前 remat 政策下**结构性**；其两个 design-class 出口之一（guard 重构）已执行（-23.5%） |
| vsetvli 交替（live dance，rotation 轮开轮 2.40M=15.7%） | **仍开放，第二优先**：被"区域不跨块"MIR 不变式挡；出路=region-scheduler 重构或 staging 工作区往返消除（softmax W4/W5），均设计级 |
| 626 守护程序（30% 语料）/accept 类直方图 | 已随 guard 谓词轮建立（52/990、4,459 declines）——后续守护类改造的现成观测面 |

### 7.2 最值得先攻的 1-2 个方向

**方向 1（首选）：分配器稳定性/coalescing。** 依据：（a）它是唯一"结构性赢已被
测得、仅被着色扰动挡住"的现成收益（rotation 的 j 类 -94.7k/call；softmax
-0.58%、synth -0.37% 已正，attention/matmul16/softmax-inner 的翻转是纯着色问题）；
（b）它同时解锁防重试清单里的 mir-licm/P3b 类与 P3 类（phi-coalescing）；（c）
验证面完全现成——rotation 的 8-case 配对集 + mv/j 类别差 + spill/reload 计数
（现存 metrics.json 即可判读），全量 2,734 扫描做关闭验证。具体首攻子项按 §3.1
接口序：先 phi-arg coalescing 提示（与 rotation 的 edge-move 同族根源），再
压力计账暴露。注意 L28：coalescing 的直接收益在指令数判据下可能为 0，其验收
应写成"rotation 边际转负 + 无新回归"而非自身指令数下降。

**方向 2（次选，设计级）：staging 工作区往返消除 / region dance 重构。** 依据：
attention 上剩余最大单一类别（vsetvli ~2.40M + 关联的 staging 往返与 e16-e64m2-e16
交替；chunk9/chunk18 各 ~950k vsetvli/call）；guard 谓词证明"删机器整体"式
改造在该家族有 -23.5% 量级的先例回报。风险：设计级（softmax W4/W5 未实施、
无实施证据），需要 DesignIssue 级评估——本轮不启动，仅列为依据充分的候选。

不建议现在投入：operator_entry（diminishing returns、运行时共享面）、P2
（几何不符）、sconst 代数（判决：无杠杆）。

### 7.3 attention-f16 轨迹（复合证据，程序区/每调用混合口径已注明）

30.88M（K3 后复测）→ 24.56M（materialization，-20.5%）→ 23.79M（addr-CSE）→
22.60M（ss）→ 21.78M（wli）→ 20.96M（bsr）→ 20.76M（x0-dst）→ 20.69M（zs）→
**15.83M（guard-pred，-23.5%）**→ 15.24M（branch-fuse）→ **14.82M（rotation
默认，-2.75%）**。全程判据=guest 动态指令数；无板级换算。

## 8. 无支持发现的类别

- **着色稳定性已修复类**：本轮没有任何证据表明当前分配器的重着色扰动已被
  消除——它是开放问题（§3.1）。
- **region-scheduler / staging 往返消除**：只有设计草图与量化目标，无实施与
  测量——按 proposal 处理。
- **增量着色**：无任何测量。
- **多 worker 收益类**：所有轮的多 worker 证据只做正确性（84/84、81/81、18/18
  at 2/4/8），自旋计数非确定性单独标记，从未用于性能结论——"并行加速"类
  无支持发现，也不应有。
- **板级/周期级一切结论**：无支持发现（判据限制，L28）。
