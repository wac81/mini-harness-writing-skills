# mini_harness 全局写作技能库

## 仓库地址

- GitHub：https://github.com/wac81/mini-harness-writing-skills
- 国内（自建服务器）：`ssh://wac@wuancheng.com:2222/home/wac/repos/mini-harness-writing-skills.git`

## 安装到 ZCode（设置 → Skills）

ZCode 的用户级 Skills 库是 `~/.zcode/skills/`。复制进去即可，设置页和会话会直接发现：

```bash
mkdir -p ~/.zcode/skills
cp -R skills/. ~/.zcode/skills/
```

不要复制到项目的 `.zcode/skills/` 或 `.agents/skills/`——那会变成项目级安装。

## 安装到 mini_harness

```bash
git clone <本仓库地址> mini-harness-writing-skills
cd mini-harness-writing-skills
./install.sh
```

安装到 `~/.miniharness/skills/`（用户级，所有项目可用；不写入任何项目目录）。
已加入 `~/.miniharness/settings.json` 的 `skills_auto`，因此默认对模型可见，直接说需求即可触发；也可以显式调用 `/skill:<名字>`。

如果桌面端用的是 **SSH 远程工作区**，技能必须装在远程主机的 `~/.miniharness/skills/`：
在远程主机上执行 `./install.sh`，或从本机同步：

```bash
rsync -az --delete -e "ssh -p 2222" skills/ user@host:~/.miniharness/skills/
```

## 技能清单

| 技能 | 用途 | 典型触发 |
|---|---|---|
| `chinese-novelist` | 从 0 写整本中文小说：三层问答定题材/主角/冲突 → 大纲与人物档案确认 → 分章创作 → 自动校验。支持中断续写。 | "写一本小说""续写我的长篇" |
| `novel-outline` | 全书 / 分卷 / 单章细纲，规划主线支线、伏笔与节奏。 | "帮我列大纲""设计伏笔" |
| `novel-expand` | 把章纲写成正文、扩写或续写一章，控制字数、节奏、章尾钩。 | "按这个细纲写 3000 字" |
| `novel-cowrite` | **人机共写**：你写一点 AI 接一点；或一次给 2–3 个情节走向/版本让你挑。 | "我卡住了，下一段怎么写""给我三个走向" |
| `novel-aidetect` | 给正文打 AI 味指数（0–10），定位到具体句段，指出该先改哪里。 | "这段有多像 AI""帮我量化检测" |
| `novel-deslop` | 去表面 AI 味：排比、空泛修辞、翻译腔、极端词、标点与符号问题。 | "太像 AI 了""帮我改得像真人" |
| `novel-human` | 去深层 AI 味：加失控感、非理性选择、情绪不闭合、私货感。 | "读着像说明书""太工整太顺" |

## 人工参与：怎么选情节走向

最直接的是 `novel-cowrite`：

- **Assist（辅助写）**：你写一段，AI 只接下一段；卡住时给 2–3 个可走方向。
- **Director（导演模式）**：你不写正文，只给"目标 / 冲突 / 情绪 / 节奏"，AI 出多版供挑。

它会先停笔给出选项表（A/B/C：发生什么、代价/风险、读感），你回 `A`、`A+B 混合` 或"都不要，改成……"后才落正文。
在 `chinese-novelist` 里也可以开局就说："每章前给我 2–3 个情节走向让我选"，否则它在规划确认后会连续写完。

## 去 AI 味：推荐顺序

1. `novel-aidetect`：先量化，拿到 AI 味指数和扣分定位（只诊断，不改稿）。
2. `novel-deslop`：改表面问题（修辞、句式、标点、重复、极端词）。
3. `novel-human`：表面干净后仍"像说明书"，再加深层人味（失控、不闭合、偏心）。
4. 改完再跑一次 `novel-aidetect` 对比。

## 显式调用

```text
/skill:novel-cowrite 主角在雨夜发现信封，给我三个走向
/skill:novel-deslop 把下面这段改得不像 AI
/skill:novel-aidetect 给这章打个分
```

## 关闭自动触发

编辑 `~/.miniharness/settings.json`，从 `skills_auto` 中删掉对应名字即可；技能仍保留，可用 `/skill:<名字>` 手动调用。全局技能默认是 manual-only，`skills_auto` 只是把它们加入自动索引。

## 来源与许可

- `chinese-novelist`：改编自 [PenglongHuang/chinese-novelist-skill](https://github.com/PenglongHuang/chinese-novelist-skill)，MIT。
- `novel-*`：改编自 [tance-mang/chinese-webnovel-skills](https://github.com/tance-mang/chinese-webnovel-skills)，MIT。

每个技能目录内都有 `LICENSE` 和 `SOURCE.md`，记录上游、版权与本地改动。