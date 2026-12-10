# NinebotDash Theme — Son Goku (八形态功率觉醒)

面向 NinebotDash 横屏仪表的**孙悟空 8 形态实时功率动态主题**。参考 `NinebotDash-Theme-EVA` 的三区无遮挡响应式架构与跨平台 Swift/Kotlin 可转译规范编写，支持地图导航联动、悬浮窗避让、胎压/天气状态栏与 60fps 气焰动效。

## 八大形态与功率区间

主题根据车辆实时输出功率（无功率数据时自动回退为车速比例）动态切换形态，内置上升快响应、下降迟滞防抖（`±2.8%`）、最小停留锁（`0.55s`）、动能回收惯性保持、跨阶瞬切与氮气爆发直冲自在极意：

| 阶段 | 形态 | 素材文件 | 归一化功率区间 | 主色调 | 专属 Live 动效 |
| --- | --- | --- | --- | --- | --- |
| 1 | 小时候（筋斗云） | `goku_stage_1.png` | `0% – 8%` | `#38BDF8` / 金黄筋斗云 | 筋斗云上下漂浮与轻摆 + 暖金云晕 |
| 2 | 长大黑发 | `goku_stage_2.png` | `8% – 22%` | `#22C55E` | 武道呼吸微幅伸缩 + 淡绿气雾上升 |
| 3 | 超赛 1 | `goku_stage_3.png` | `22% – 38%` | `#FACC15` | 暖金气焰呼吸 + 金色上升光粒 |
| 4 | 超赛 2 | `goku_stage_4.png` | `38% – 54%` | `#EAB308` / `#60A5FA` | 蓝白高频电弧闪电劈裂 + 脉冲八角光环 |
| 5 | 超赛 3 | `goku_stage_5.png` | `54% – 68%` | `#F97316` | 炽烈橙金气焰上升流 + 高负载微震 |
| 6 | 超赛神·红 | `goku_stage_6.png` | `68% – 81%` | `#DC2626` | 绯红神之火丝升腾 + 柔光神环 |
| 7 | 超赛蓝 | `goku_stage_7.png` | `81% – 92%` | `#06B6D4` | 电蓝气焰 + 掌心龟派气功光球脉动 |
| 8 | 自在极意 | `goku_stage_8.png` | `92% – 100%` | `#E2E8F0` / `#A78BFA` | 银白星尘粒子 + 银紫热浪光晕 + 色散时速 |

## 快速切图与打包

### 1. 将 4×2 八形态立绘图自动切为 8 张透明 PNG

将生成好的 4×2 八形态立绘图（例如下载的 `goku_sheet.jpg`）传入切图脚本，自动完成裁剪、暗底去背柔化、统一尺寸（保证总 RGBA 占用低于 NinebotDash 的 24 MiB 限制）并生成 `preview.jpg`：

```bash
python3 scripts/slice_goku_sheet.py /path/to/goku_sheet.jpg
```

如果暂未放入立绘图，也可以先生成占位图用于真机/模拟器联调：

```bash
python3 scripts/slice_goku_sheet.py --placeholder
```

### 2. 校验并打包 `.ndtheme`

```bash
python3 scripts/package_theme.py
```

脚本会校验 `theme.json` 与 24 MiB RGBA 预算，并在 `dist/Goku-1.0.0.ndtheme` 生成可直接导入 NinebotDash 的主题包；也可以将本仓库推送至 GitHub 后，在 NinebotDash 的「主题市场 → Git 导入」直接导入。
