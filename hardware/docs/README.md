# HDV 文档索引

## 当前硬件设计入口

| 文档 | 内容 |
|---|---|
| `hdv_design.md` | **当前 HDV RTL 权威设计说明**。合并原 full mechanism、module walkthrough、prefetch config、scalar backend comparison、EP demand analysis、bug roadmap 六份文档，并按当前 RTL 重新整理。推荐先读这个。 |
| `hdv_dependency_and_kernel_guide.md` | **当前相关性、EP/p-bit 契约与 kernel 编写准则**。逐模块说明 scalar/vector/访存/控制相关由谁处理，给出 p-bit 编码、`*_hdv_1` kernel 改写实例，并说明已移除的 same-EP suppression 与当前 source-lifetime-aware WAR release。依赖与 p-bit 主题以此文档为准。 |
| `hdv_program_porting_guide.md` | **HDV 程序移植指南**。普通 RVV kernel 改造成 HDV task 的规则：`.hdv_task`、task entry、`lui x0, imm20` HINT、p-bit、`packet256`/`cross`、loop flags、`prefetch_mode`/`prefetch_disable`、task-end 和 sweep 验证。 |

## 历史文档（archive/）

| 文档 | 内容 |
|---|---|
| `archive/hdv_minimal_scalar_core_plan.md` | 早期"最小标量核"草案，当前已演进为 `hdv_scalar_backend`。 |
| `archive/cva6_hdv_minimal_integration_plan.md` | 早期 CVA6→HDV 标量后端接入计划，当前已落地在 `scala_backend/`。 |
| `archive/hdv_avl_sweep.md` | 2026-06-22 左右的 AVL sweep 历史快照；其中 kernel 集合、失败状态和 CSV 文件名已过时。 |
| `archive/hdv_kernel_status.md` | 2026-06-22 左右的 kernel 状态历史快照；当前通过/性能状态不要以此为准。 |

## 当前数据与脚本

| 项目 | 说明 |
|---|---|
| `hardware/kernel_sweep.sh` | 当前统一 sweep/单点脚本，支持 `point`、`all`、`--skip-long`、`--append` 和 `KERNEL_SWEEP_OUT=<dir>`。 |
| `hardware/kernel_sweep_sum.sh` | 从 log 直接重建 `kernel_all.csv` 和各单项 CSV；不读取旧 per-kernel CSV，避免 stale 数据混入。 |
| `kernel_sweep_out*/kernel_all.csv` | 当前 sweep 汇总 CSV。需要保留多组实验时，用不同 `KERNEL_SWEEP_OUT` 目录。 |

## 阅读顺序

1. `hdv_design.md` - 建立当前 RTL 全局理解，并按模块查具体逻辑
2. `hdv_dependency_and_kernel_guide.md` - 理解实际相关性处理、EP/p-bit 契约和 kernel 安全边界
3. `hdv_program_porting_guide.md` - 按格式改写新 app；涉及依赖判断时以上一份文档为准
4. `kernel_sweep.sh` / `kernel_sweep_sum.sh` - 跑单点、sweep 和汇总
