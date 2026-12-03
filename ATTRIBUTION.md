# 来源与许可

本仓库是以下两个 MIT 项目的本地精选与改写版本，不含上游截图资源。

## chinese-novelist

- 上游：https://github.com/PenglongHuang/chinese-novelist-skill
- 版权：Copyright (c) 2026 PenglongHuang
- 许可：MIT（全文见 `skills/chinese-novelist/LICENSE`）
- 本地改动：仅省略 README 使用的截图资源；在 SKILL.md 开头加了一段 mini_harness 使用提示，正文流程未改。

## novel-*

- 上游：https://github.com/tance-mang/chinese-webnovel-skills
- 版权：Copyright (c) 2026 tance-mang
- 许可：MIT（全文见各技能目录的 `LICENSE`）
- 本地改动：将 `cowrite / outline / expand / deslop / aidetect / human` 重命名为 `novel-*`；
  调整了对已安装/未安装兄弟技能的引用；每个技能复制了完整的 `references/` 集合；
  `novel-cowrite` 增加了 A/B/C 情节走向选项格式。

各技能目录内的 `SOURCE.md` 记录了对应上游与改动说明。