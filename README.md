# 中文小说创作与去 AI 味技能包

这是 **mini_harness 插件市场**的源仓库。7 个技能以插件形式发布，安装在应用内完成，不需要手动复制到任何目录（不要放进 `~/.miniharness/skills`、`~/.zcode/skills` 或任何项目目录）。

## 安装

1. 打开 mini_harness → **设置 → 插件**；
2. 点“刷新目录”；
3. 搜索 `小说`、`去 AI 味` 或 `novel-`，点安装。

插件安装后由应用管理，出现在“已安装”里，并按工作区生效。

## 插件清单

| 插件 ID | 用途 |
|---|---|
| `chinese-novelist` | 从 0 写整本中文小说：三层问答定题材/主角/冲突 → 大纲确认 → 分章创作 → 校验续写 |
| `novel-outline` | 全书 / 分卷 / 单章细纲，主线支线、伏笔与节奏 |
| `novel-expand` | 把章纲写成正文、扩写或续写一章，控制字数与章尾钩 |
| `novel-cowrite` | 人机共写：卡在下一段时给 2–3 个情节走向让你挑，或你定目标/冲突/情绪，AI 出多版 |
| `novel-deslop` | 去表面 AI 味：排比、空泛修辞、翻译腔、极端词、标点与符号 |
| `novel-aidetect` | AI 味量化打分（0–10）+ 定位到具体句段，只诊断不改稿 |
| `novel-human` | 去深层 AI 味：失控感、非理性选择、情绪不闭合、留白 |

## 人工选情节走向

用 `novel-cowrite`。它会先停笔给出 A/B/C 选项表（发生什么、代价/风险、读感），你回 `A`、`A+B 混合` 或“都不要，改成……”后才落正文。

在 `chinese-novelist` 里开局说“每章前给我 2–3 个情节走向让我选”，否则它在规划确认后会连续写完。

## 去 AI 味顺序

1. `novel-aidetect`：先量化，拿 AI 味指数和扣分定位；
2. `novel-deslop`：改表面问题；
3. `novel-human`：表面干净后仍像说明书，再加深层人味；
4. 改完再跑一次 `novel-aidetect` 对比。

## 仓库结构

```
skills/<id>/SKILL.md     插件源文件
skills/<id>/references/  参考资料
packages/<id>.zip        插件包（ZIP 根目录是 SKILL.md）
```

插件市场条目固定到本仓库的提交，并用 `packages/*.zip` 的 SHA-256 校验；ZIP 内的 `SKILL.md` 与 `skills/<id>/SKILL.md` 逐字节一致。

## 来源与许可

- `chinese-novelist`：改编自 [PenglongHuang/chinese-novelist-skill](https://github.com/PenglongHuang/chinese-novelist-skill)，MIT。
- `novel-*`：改编自 [tance-mang/chinese-webnovel-skills](https://github.com/tance-mang/chinese-webnovel-skills)，MIT。

每个技能目录内都有 `LICENSE` 和 `SOURCE.md`，记录上游、版权与本地改动。详见 `ATTRIBUTION.md`。

## 开发调试（可选）

只想在本地试跑、不经过插件市场时：

```bash
harness --skills-dir skills
```

这只是开发期临时加载，不是安装方式。