# NinebotDash Themes Collection

面向 NinebotDash 横屏仪表的多主题仓库。所有主题按独立自包含子目录存放在 `themes/` 下，并通过根目录 `ninebot-themes.json` 统一索引，同时由脚本自动维护根目录 `theme.json` 兼容默认导入。

## 主题列表

| 主题 | 简介 | 主题目录 | 快捷导入地址 |
| --- | --- | --- | --- |
| **GOKU · 七龙珠八形态** | 原创居中悟空主舞台布局，左翼战斗力探测器（Scouter）、右翼胶囊公司龙珠雷达与能量核心、底部中心扩散龟派气功充能轨；随实时输出功率在小时候（筋斗云）至自在极意 8 大形态间爆气切换。 | [themes/goku](themes/goku) | `SilenceXSJ/NinebotDash-Theme@main#themes/goku` |

## 在 NinebotDash 中导入

1. **Git 仓库多主题导入（推荐）**：打开 NinebotDash「主题市场 → Git 导入」，直接粘贴 `SilenceXSJ/NinebotDash-Theme`，在子主题列表中选择对应主题目录。
2. **指定子目录直连导入**：直接粘贴带 `#` 子路径的地址，例如 `SilenceXSJ/NinebotDash-Theme@main#themes/goku`（注意不要粘贴 GitHub 网页的 `/tree/main/themes/goku`）。
3. **离线包导入**：运行打包脚本后，在「主题市场 → ZIP 包」中选择 `dist/` 下生成的 `.ndtheme` 文件。

## 目录结构

```text
.
├── ninebot-themes.json          # 多主题索引清单（Git 导入时列出所有可选子主题）
├── theme.json                   # 根目录兼容清单（由脚本自动同步至首个主题，避免根导入/ZIP 报未检测到主题文件）
├── themes/
│   └── goku/                    # 每个主题独立一个自包含子目录
│       ├── theme.json           # 主题清单（路径均相对当前主题目录）
│       ├── GokuTheme.swift      # 单文件跨平台绘制入口
│       ├── preview.jpg          # 主题预览图
│       └── assets/              # 主题贴图资源（单主题解码 RGBA 需 ≤ 24 MiB）
├── registry/
│   └── repos/
│       └── silencexsj-goku.json # 官方社区索引（NinebotDash-Themes）PR 注册模板（指定 subpath）
└── scripts/
    ├── package_theme.py         # 多主题语法校验 + 同步根 theme.json + 24 MiB 检查 + .ndtheme 打包
    └── slice_goku_sheet.py      # 悟空 4×2 精灵图切图脚本
```

## 新增主题流程

1. 在 `themes/` 下新建子目录，例如 `themes/<theme_id>/`，放入该主题独立的 `theme.json`、`<Name>Theme.swift`、`preview.jpg` 与 `assets/`。
2. 在根目录 `ninebot-themes.json` 的 `"themes"` 数组中追加 `"themes/<theme_id>"`。
3. 如需上架官方社区市场（`zyfzsi/NinebotDash-Themes`），在 `registry/repos/silencexsj-<theme_id>.json` 中配置 `"subpath": "themes/<theme_id>"` 并向官方索引的 `repos/` 提交 PR。
4. 运行校验与打包脚本（自动同步根目录 `theme.json` 并逐个打包 `.ndtheme`）：

```bash
# 校验并打包仓库内全部主题
python3 scripts/package_theme.py

# 或仅校验并打包单个主题
python3 scripts/package_theme.py goku
```
