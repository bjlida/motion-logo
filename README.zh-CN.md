# Motion Logo Skill

**简体中文** · [English](README.md)

<p align="center">
  <img src="./assets/readme/hero-zh.svg" width="100%" alt="Motion Logo Skill：给 AI Agent 用的动效 Logo 设计技能，右侧为四个规格图标的样例板">
</p>

> **这是个技能项目，不是一套 Logo 素材。** 整个仓库就是一个 agent skill——一份教 AI Agent 学会设计动效 Logo 的说明书。它把「黑色舞台上排开的 glossy 吉祥物图标」这类高级感，拆成可复用的结构规则与动效参数，让 Agent 每次都能稳定产出同水准的**原创**作品，而不是一坨渐变。下面画廊里的那些图标，就是这套方法跑出来的结果——既是证据，也是可以直接改的起点。

![Agent Skill](https://img.shields.io/badge/Agent%20Skill-motion--logo-2F62E3?style=flat-square)
![Format](https://img.shields.io/badge/output-SVG%20%2B%20HTML-1B2E6E?style=flat-square)
![Dependencies](https://img.shields.io/badge/dependencies-none-FFB020?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-2F62E3?style=flat-square)

纯 Markdown + SVG/HTML 模板，零依赖、无需构建。装载即用，跨 Agent 通用。

[示例画廊](#示例画廊) · [核心方法](#核心方法) · [安装](#安装) · [发给 Agent 的代码](#发给各大-ai-agent-的代码) · [案例](#案例敲着学英语)

---

## 示例画廊

十个虚构品牌，各一个图标——**同一套四层结构，不同的配色与动效词汇**。所有 SVG 内嵌动效，拖进浏览器就能看到呼吸、浮动、眨眼。打开 [`examples/gallery/showcase.html`](examples/gallery/showcase.html) 可看带错峰入场的完整展示页。

<p>
<img src="examples/gallery/nimbus.svg" width="62" alt="Nimbus">
<img src="examples/gallery/ledger.svg" width="62" alt="Ledger">
<img src="examples/gallery/sprout.svg" width="62" alt="Sprout">
<img src="examples/gallery/byte.svg" width="62" alt="Byte">
<img src="examples/gallery/ember.svg" width="62" alt="Ember">
<img src="examples/gallery/pulse.svg" width="62" alt="Pulse">
<img src="examples/gallery/orbit.svg" width="62" alt="Orbit">
<img src="examples/gallery/ink.svg" width="62" alt="Ink">
<img src="examples/gallery/tempo.svg" width="62" alt="Tempo">
<img src="examples/gallery/crumb.svg" width="62" alt="Crumb">
</p>

| 品牌 | 概念 | 配色 | 动效词汇 |
|---|---|---|---|
| **Nimbus** | 等你抬头的天气，一朵会打盹的云 | 天蓝渐变 + 日光黄点缀 | `float 3s` + `blink 4.2s` |
| **Ledger** | 不唠叨的记账，硬币就是主角 | 琥珀金 + 青绿点缀 | `breathe 2.6s` + `blink 4.4s` |
| **Sprout** | 习惯打卡，一株还活着的绿 | 叶绿 + 阳光橙 | `breathe 2.8s` + `sway 2.6s` |
| **Byte** | 有表情的终端，工具感但不冰冷 | 石板灰 + 薄荷绿 | `blink 4.5s` + `caret 1s` |
| **Ember** | 露营向导，爬完山坐着烤的那堆火 | 余烬橙 → 红 | `flicker 2.6s` + `pulse 2.2s` |
| **Pulse** | 心率与呼吸训练，节拍就是界面 | 玫瑰红 | `heartbeat 1.6s` + `pulse 2.2s` |
| **Orbit** | 专注计时，天上只有一颗星一个月亮 | 紫罗兰 → 靛蓝 | `breathe 3s` + `orbit 9s` |
| **Ink** | 手写笔记，一滴墨轻轻落在纸上 | 青绿 | `squash 2.8s` + `blink 4.4s` |
| **Tempo** | 音乐练习，一个会回拍子的音符 | 洋红 → 紫 | `bounce 1.2s` + `pulse 2.6s` |
| **Crumb** | 烘焙食谱，炉子里还有热的东西 | 陶土橙 | `breathe 2.8s` + `steam 3.2s` |

十个方向不是同一图形的参数微调：云、硬币、嫩芽、终端、火苗、心、星球、墨滴、音符、面包。**动效由角色的物理属性决定**——火会摇、水会被压扁、心会跳两下、音符有拍子、星球会转。词汇表真正编码的就是这条判断：动作从角色的物理来，不从"哪个可爱"来。品牌均为虚构，用于演示这套系统跨品类的复用能力。

## 它解决什么问题

直接对 AI 说"帮我设计个 logo"，结果通常是三种：一个通用的字母组合、一个渐变圆角方块、或者一段看起来很忙但站不住的图形。**问题不在模型不会画，而在没有可执行的评判标准。**

motion-logo 把设计过程拆成 Agent 能照做的步骤和能验证的参数：

| 没有技能 | 有 motion-logo |
|---|---|
| 一次只给 1 个方案，好坏全凭感觉 | 3–12 个**彼此不同**的方向，并说明推荐理由 |
| 图形随意，圆角/间距/尺寸各不一样 | 统一 `viewBox`、squircle `rx`、居中区域，秩序先立住 |
| 动效堆砌，或干脆没有 | 每图标 1 个待机循环 + 1 个弹性点缀，参数写死 |
| 换一次对话就换一个风格 | 四层材质栈 + 三档配色模型，风格可复现 |
| 抄参考作品的图形和文案 | 硬性规则：只借结构与手感，图形/品牌/文案全部重写 |

设计语言提炼自 [@ktnr23](https://x.com/ktnr23) 的 *Figma Motion Study* 一类的动效图标作品，但**只迁移结构与手感**——本文档不包含原作品的任何图形、配色或文案。

## 你能得到什么

1. **单个 SVG Logo** — `viewBox="0 0 100 100"`，squircle 底，四层材质，CSS 动效内嵌，自带 `prefers-reduced-motion` 降级。可直接当 favicon、App 图标、头像。
2. **展示页** — 多方向并排对比，错峰入场 + hover 反馈，明暗双主题。适合给团队/客户看方案。
3. **场景预览** — 把 Logo 当角色放进真实产品界面（启动页、练习卡、空状态），响应交互并庆祝。
4. **品牌色对齐** — 给一张官网截图，自动提取「主色/深色/点缀色」三档并映射到图标各层。

## 核心方法

一句话：**秩序框架 + 四层材质栈 + 三段动效**。

<p align="center">
  <img src="./assets/readme/method-zh.svg" width="100%" alt="左：同一个图标逐层叠加——渐变底、光泽高光、吉祥物剪影、五官表情；右：三种动效——错峰入场、待机循环、离散点缀">
</p>

- **秩序框架**：多图标用等距网格，同尺寸、同圆角、同间距；间距 ≈ 单元宽度 1/4～1/3。高级感来自"整齐"，不来自单个图形多复杂。
- **四层材质栈**：每个图标自底向上分四层，每层独立分组，方便单独打关键帧。
- **三段动效**：ease-out 错峰入场（60–120ms）+ 2.2–3s 轻循环（幅度 3–5%）+ 一个 spring/steps 弹性点缀。

### 四层材质栈

| 层 | 作用 | 实现要点 |
|---|---|---|
| ① 渐变底色 | 定调 | 2 档同色系或相邻色系渐变；同组图标饱和度/明度一致 |
| ② 光泽高光 | 造体积 | 顶部弧形白带，`opacity` 0.18–0.3 |
| ③ 吉祥物剪影 | 识别 | 几何图元为主，占中心 50–60% 面积 |
| ④ 五官表情 | 灵魂 | 眼/嘴/腮红，高对比；**对比预算全花在这里** |

### 动效硬参数（节选）

| 类型 | 名称 | 参数 |
|---|---|---|
| 待机 | breathe 呼吸 | `scale 1→1.035`，2.2–3s ease-in-out infinite |
| 待机 | float 浮动 | `translateY 0→-3px`，3s |
| 待机 | flicker 摇曳 | `scale 1.04 + rotate -2deg`，origin bottom，2.6s |
| 待机 | squash 挤压 | `scale(0.97,1.04)`，origin bottom，2.8s |
| 待机 | bounce 弹跳 | `translateY 0→-4px`，1.2s |
| 待机 | heartbeat 心跳 | `scale 1→1.07→0.99→1.045→1`，1.6s |
| 待机 | steam 蒸汽 | `opacity .15→.6 + translateY +2→-4px`，3.2s |
| 点缀 | blink 眨眼 | `scaleY 1→0.12`，4–4.5s **steps(1)** |
| 点缀 | wag 摆动 | `rotate ±6deg`，origin bottom，2.2s |
| 点缀 | pulse 呼吸灯 | `opacity 1↔0.55`，2.2s |
| 点缀 | orbit 环绕 | `rotate 0→360deg`，8–9s linear，origin 为行星圆心 |
| 页面 | 错峰入场 | `opacity 0→1 + translateY 18px→0`，0.7s `cubic-bezier(.22,1,.36,1)`，卡片延迟 60–120ms |

完整词汇表见 [`references/motion-study-system.md`](references/motion-study-system.md)。

## 安装

### 方式一：命令行克隆（推荐）

装在哪儿取决于 Agent。WorkBuddy 和 Claude Code 都有会自动索引的 skills 目录；Codex 没有这个目录，得在 `AGENTS.md` 里指给它看；豆包则完全没有文件系统。

| Agent | 克隆到 | 怎么被识别 |
|---|---|---|
| **WorkBuddy** | `~/.workbuddy/skills/motion-logo` | 启动时索引 skills 目录，用户级，所有项目可用 |
| **Claude Code** | `~/.claude/skills/motion-logo` | 同样自动索引，用 `/motion-logo` 调用；项目级用 `.claude/skills/motion-logo` |
| **Codex CLI** | `skills/motion-logo`（放哪都行） | 没有 skills 目录。Codex 只读 `AGENTS.md`，所以要加方案 C 那段并指向克隆下来的 `SKILL.md` |
| **豆包** | — | 只能聊天、不能读盘。跳过克隆，直接按方案 B 粘规范 |

```bash
# WorkBuddy —— 用户级，所有项目可用
git clone https://github.com/bjlida/motion-logo.git ~/.workbuddy/skills/motion-logo

# Claude Code —— 用户级
git clone https://github.com/bjlida/motion-logo.git ~/.claude/skills/motion-logo

# Claude Code —— 仅当前项目生效
git clone https://github.com/bjlida/motion-logo.git .claude/skills/motion-logo

# Codex CLI —— 项目级，克隆后还要在 AGENTS.md 里加引用（见方案 C）
git clone https://github.com/bjlida/motion-logo.git skills/motion-logo
```

Windows PowerShell：

```powershell
# WorkBuddy
git clone https://github.com/bjlida/motion-logo.git "$env:USERPROFILE\.workbuddy\skills\motion-logo"

# Claude Code
git clone https://github.com/bjlida/motion-logo.git "$env:USERPROFILE\.claude\skills\motion-logo"

# Codex CLI
git clone https://github.com/bjlida/motion-logo.git skills\motion-logo
```

> 装完确认 `SKILL.md` 首行 frontmatter 里有 `name: motion-logo`。WorkBuddy 和 Claude Code 下次启动会自动索引，不用额外配置；Codex 需要一次性写好方案 C 里的 `AGENTS.md` 条目。

### 方式二：不需要安装

不想动目录也行：直接把 `SKILL.md` + `references/motion-study-system.md` 的全文粘进对话，Agent 会把它当成当前会话的工作流。见下一节「方案 B」。

---

## 发给各大 AI Agent 的代码

下面四段是**直接复制粘贴**的。A/B/C 选一个，D 是日常触发。

### A. 通用安装指令

适用于任何能执行 shell 的 Agent：Claude Code、Codex CLI、Gemini CLI、Cursor、Windsurf、Cline、WorkBuddy、OpenHands……

```text
我要安装一个 Agent Skill，名叫 motion-logo，用于设计动效 Logo / App 图标。

请按顺序执行：
1. 把 https://github.com/bjlida/motion-logo.git 克隆到名叫 motion-logo 的目录：
   - WorkBuddy: ~/.workbuddy/skills/motion-logo
   - Claude Code: ~/.claude/skills/motion-logo
     （项目级则用 .claude/skills/motion-logo）
   - Codex CLI: skills/motion-logo，然后必须把方案 C 那段引用加进 AGENTS.md，
     否则 Codex 不会加载它
   - 其他 Agent：放到它约定的 skills / rules 目录
2. 读取 motion-logo/SKILL.md，确认 frontmatter 含 name: motion-logo，并核对 references/ 与 assets/ 下的文件都在。
3. 向我汇报：安装的绝对路径、文件清单、以及你打算在什么条件下加载它。
4. 从此以后，遇到「设计 logo / App 图标 / 吉祥物 / 动效图标 / 解读动效设计案例 / 给现有 logo 改配色」这类请求，
   先读 SKILL.md 再动手，不要凭记忆发挥。
```

### B. 无文件系统的 Agent（ChatGPT / Claude 网页版 / 豆包 / Kimi / 通义）

把规范当上下文注入，适用于只能聊天、不能读盘的场景：

```text
下面是一份「动效 Logo 设计技能」的完整规范。请把它当作本次会话的默认工作流：
不要摘要、不要复述规范，直接按它执行。规范里所有"必须"都是硬约束。

--- SKILL.md 开始 ---
（在此粘贴 SKILL.md 全文）
--- SKILL.md 结束 ---

--- 设计系统开始 ---
（在此粘贴 references/motion-study-system.md 全文）
--- 设计系统结束 ---

现在开始第一个任务：<在这里写你的需求>
```

> 小技巧：文件较长时先只粘 `motion-study-system.md`（参数表），够用了；`SKILL.md` 负责流程，可以口述。

### C. 项目级注入（AGENTS.md / CLAUDE.md / .cursor/rules）

**Codex CLI 必须走这一步**——它没有 skills 目录，`AGENTS.md` 是唯一能告诉它"有这么个技能"的地方。同一段东西对 Claude Code（`CLAUDE.md`）、Cursor（`.cursor/rules`）以及其他读项目指令文件的 Agent 都通用。

```markdown
## Motion Logo 技能

当任务涉及 logo、App 图标、吉祥物、动效图标、动效设计案例解读、给 logo 改配色时：
1. 先读 `skills/motion-logo/SKILL.md`，判清任务属于哪一级（L1–L5），只走该级的步骤，不要一律跑全流程。
   （路径按实际装的位置替换：Claude Code 项目级是
   `.claude/skills/motion-logo/SKILL.md`，WorkBuddy 是
   `~/.workbuddy/skills/motion-logo/SKILL.md`。）
2. 设计参数以 `references/motion-study-system.md` 为准：四层材质栈 + 动效硬参数表。
3. 硬约束：只借结构与手感、禁止复用参考作品的图形/品牌/文案；每个 SVG 必须含
   `prefers-reduced-motion` 降级；单图标同时运动的元素 ≤2。
4. 产出后必须做 XML 校验（`[xml]` 解析或等价方式），坏文件不许交付。
```

### D. 装好之后，日常一句话触发

同一个需求，按各家的调用方式写：

```text
# WorkBuddy —— 直接描述任务，技能会自动从 skills 目录加载
用 motion-logo 给「<产品名>」设计 6 个方向的动效图标
```

```text
# Claude Code —— 斜杠命令
/motion-logo 帮我按这个案例的结构，做一个 <行业> 品牌的动效 Logo
```

```text
# Codex CLI —— 没有斜杠命令，必须点名文件
读 skills/motion-logo/SKILL.md，为「<产品名>」设计 6 个方向的动效图标
```

```text
# 豆包 —— 粘完方案 B 的规范后，直接说人话就行
按上面的规范，为「<产品名>」设计 6 个方向的动效图标
```

---

## 使用流程

技能按**任务分级**执行，不是一套固定动作跑到底——要一个 favicon 却走完六方向品牌发散，是这类技能最常见的过度设计。

| 级 | 你说什么 | 走哪几步 | 产出 |
|---|---|---|---|
| **L1** 单图标 | "做个 favicon""要个头像""一个图标" | 1 → 4 → 5 → 9 | 1 个 SVG |
| **L2** 品牌定调 | "设计个 logo""来几个方向" | 1 → 3 → 4 → 5 → 6 → 9 | 3–6 个 SVG + 展示页 |
| **L3** 完整交付 | "全套""接到产品里" | 1–9 | 上述 + 场景预览 |
| **L4** 改存量 | "改配色""太花了""只重做展示页" | 定向单步 + 9 | 被改的文件 |
| **L5** 位图 | "导出 PNG""要 1024 的" | 11 | PNG / ZIP |
| **L0** 只解读 | "这案例为什么好看" | 2 | 可迁移清单 |

拿不准就按 L2 走——默认档，成本可控且总能交付可用的东西。

| 步 | 做什么 | 你需要提供 |
|---|---|---|
| 1 | 澄清需求（一次性问齐），缺项按**明示的**假设补齐 | 品牌名、行业、核心概念、品牌色/官网截图、使用场景 |
| 2 | 案例解读（四步法，区分观察与推断） | 参考案例链接或截图 |
| 3 | 概念发散 3–12 个方向（数量随请求定） | —— |
| 4 | 生成 SVG（四层栈 + 内嵌动效，单文件 ≤6 KB） | —— |
| 5 | 套用动效硬参数 | —— |
| 6 | 生成展示页 | —— |
| 7 | 品牌色对齐 | 官网截图 |
| 8 | 场景预览 | 一句"做成 XX 场景预览" |
| 9 | 校验（结构跑脚本，其余靠眼睛） | —— |
| 10 | 交付展示页 + 推荐 SVG | —— |
| 11 | 导出位图（仅在明确要求时） | 倍率、底色 |

**最省事的起手式**——一句话把 5 个要素塞满，Agent 就不会追问：

```text
品牌叫「敲着学英语」，做英语打字练习的 Web 产品，核心概念是"敲一下就学会"。
主色 #2F62E3、深色 #1B2E6E、点缀橙 #FFB020，浅蓝白底。
要 App 图标 + 网页用，做 6 个方向。
```

---

## 什么算废稿

一个技能的水平，取决于它拒绝交付什么。下面这些是"初看还行、其实是废稿"的形态：

1. **渐变球 + 白色字**——最典型的 AI logo，没有任何角色隐喻
2. **腮红/高光飘在渐变底上**，没落进剪影——说明分层没做
3. **一个图标堆四个动效**——旋转 + 浮动 + 呼吸 + 闪烁，看着努力，其实很吵
4. **六个"方向"其实是同一个形状换六种颜色**——违反唯一要紧的那条规则
5. **用 `<text>` 打产品名当主视觉**——依赖字体、缩放糊、`<img>` 引入时可能不加载
6. **拿 emoji 或 iconfont 当剪影**——不能分层、不能染品牌色、跨平台不一致
7. **循环动效用了 spring**——持续过冲，看久了真的晕；spring 只配一次性点缀
8. **第 13 张卡片抢在第一个出现**——因为错峰延迟只写到 12

### 怎么校验

两类检查，故意分开：

```powershell
# 结构项：XML、viewBox、squircle 圆角、reduced-motion、动画数量、
# 渐变 stop 数、文件体积、<title>、重复 id
./tools/validate-svg.ps1 -Dir ./examples/gallery
```

```
FILE                         STATUS     KB  ANIM  PROBLEMS
------------------------------------------------------------------------------
nimbus.svg                   PASS        2     2
byte.svg                     FAIL      1.7     3  anim=3>max
old-draft.svg                FAIL        2     2  no-reduced-motion

1/3 passed, 2 failed
```

剩下的**只能靠眼睛**，技能也是这么写的，没假装能自动测：腮红在不在剪影内、32px 还认不认得出、一组是否像一家、有没有参考案例的残留。声称能查这些的 linter 都是在骗人。

---

## 案例：敲着学英语

这是技能的真实产出，`examples/knock-english/` 里有全部文件，可直接打开对照。

**输入**：一句需求 + 一张官网截图 + 一个参考案例（Figma Motion Study）。

**过程**：先按四步法解读参考案例，抽出「squircle + 渐变底 + 光泽 + 吉祥物 + 发光眼」四层结构，和「错峰入场 / 呼吸 / 眨眼」三段节奏；再围绕"敲键盘 + 学英语"发散 6 个方向；最后用官网截图的三档色重新映射。

**6 个方向**：

| # | 方向 | 概念 | 动效 |
|---|---|---|---|
| 01 | 键帽猫 ★ | 猫耳键帽 + 字母 `a`，最贴"敲着学" | breathe + blink |
| 02 | 打字鹦鹉 | "开口说"，暖橙形象 | float + 振翅 |
| 03 | 萌鬼光标 | 光标人格化，俏皮 | squash 挤压回弹 |
| 04 | ABC 机器人 ★ | 金属屏脸 + LED 眼，工具感 | pulse 呼吸灯 + wag 天线 |
| 05 | 火苗精灵 | 学习热情 | flicker 摇曳 |
| 06 | 星星精灵 | 掌握时刻，适合 reward | twinkle 闪烁 |

★ = 用户最终选定，并按官网配色重制：亮蓝 `#2F62E3` 做主渐变，深蓝 `#1B2E6E` 做五官，橙色 `#FFB020` 只出现在腮红和天线球上（占比 <5%）。

<p>
<img src="examples/knock-english/logos/01-keycap-cat.svg" width="88" alt="键帽猫">
<img src="examples/knock-english/logos/04-robot-abcs.svg" width="88" alt="ABC 机器人">
<img src="examples/knock-english/logos/02-typing-parrot.svg" width="72" alt="打字鹦鹉">
<img src="examples/knock-english/logos/03-ghost-keyboard.svg" width="72" alt="萌鬼光标">
<img src="examples/knock-english/logos/05-flame-sprout.svg" width="72" alt="火苗精灵">
<img src="examples/knock-english/logos/06-twinkle-star.svg" width="72" alt="星星精灵">
</p>

**额外两步**（技能里是可选项，但效果最好）：

- `showcase.html` — 展示页同步成官网的浅色蓝白主题，01/04 标"已选"，其余 4 个降为备选。
- `practice-preview.html` — 把键帽猫放进一个真实练习卡：逐字母判定输入（未敲灰 / 当前蓝光标 / 正确深蓝 / 错误橙波浪线），敲完整句猫跳一下庆祝、状态变 `NICE ✓`，Enter 切下一句。单文件、零依赖。

复现这个案例的 prompt：

```text
参考 Figma Motion Study 的结构和手感，给「敲着学英语」做动效 Logo。
产品是英语打字练习网站，核心概念"敲一下就学会"。
[附官网截图] 用它的配色。
先给 6 个不同方向，再按我选的做展示页，最后做成句子练习场景预览。
```

---

## 提示词案例

按场景挑一条改产品名就能用。

**1. 从零设计（信息齐全）**

```text
用 motion-logo 给「晨读」设计动效 Logo。做冥想+晨间阅读 App，核心概念"每天十分钟"。
主色想走雾蓝，中性深色，点缀用暖金。要 6 个方向，每个说明为什么这个角色能代表产品。
```

**2. 只有一句话（让 Agent 自己补全）**

```text
/motion-logo 给一个叫「Fable」的儿童故事 App 做 logo，动效要可爱但不幼稚。
缺的信息你按最合理的假设补，最后列出你假设了什么。
```

**3. 对齐官网配色**

```text
[附网站截图] 这是我现在的官网风格，把 01 和 04 改成这套配色，展示页也同步过来。
点缀色只用在小面积元素上。
```

**4. 解读案例并借鉴（先拆再画）**

```text
这是我很喜欢的一个动效作品 [链接/截图]。先按四步法解读：一句话总结、好看在哪、
用了什么技术、如何复用。产出可迁移清单，然后按清单给「<产品>」做一版，
不要复用它的图形和文案。
```

**5. 已选方案深化 + 出图**

```text
01 定了。帮我：① 微调眼睛形状让它更"专注"；② 导出 1024/180/120/60 四个尺寸的 PNG；
③ 给一套 favicon（含 32px 单色版）。
```

**6. 场景预览**

```text
把这个 logo 做成一个"专注计时"场景预览：单文件 HTML，番茄钟倒数，
完成时猫跳起来庆祝、状态文字变化。风格延续我的官网。
```

**7. 修手感（太吵）**

```text
现在动效太多了，看着累。按 motion-study-system.md 的克制原则收敛：
每个图标只留 1 个循环 + 1 个点缀，其余全删，幅度不超过 4%，
点缀改成 steps() 的离散眨眼，而不是持续浮动。
```

**8. 做一整个品牌家族**

```text
用同一套四层材质和配色，做 8 个功能图标：首页、课程、复习、成就、设置、搜索、通知、我的。
要求 8 个能明显看出是一家人，但每个功能一眼可辨。
```

**9. 只重做展示页**

```text
logo 不动，把展示页改成深色舞台版，卡片错峰入场，每张卡加概念说明和动效标签。
```

**10. 加约束的反面写法（更可控）**

```text
设计一个动效 logo，但：不要渐变球、不要字母组合、不要 3D 拟物过度、
不要超过 2 个同时运动的元素、不要用参考作品的任何图形。先给我 3 个草图方向再动手。
```

**11. 让它先审计这个技能本身**

```text
先别画。审计这个 skill：读 SKILL.md、references/ 和 assets/，报告
(1) 哪条规则和另一条规则矛盾；(2) 哪个步骤没有可验证的产出；
(3) 模板里有没有没写进文档的占位符；(4) 卡片数超过内置 nth-child 延迟档会出什么问题；
(5) 有哪些说法理论上成立、浏览器里不成立。发现问题直接修，然后把 diff 给我看。
```

改完技能就跑一遍这条——本仓库的 v1.1 就是这条提示词跑出来的结果。

---

## 设计参数速查

不想读全文档时，记住这几条就够验收：

- 画布 `viewBox="0 0 100 100"`，主体在 `6..94` 区域内，squircle `rx≈24`
- 渐变只用 2 个 stop，同组图标饱和度/明度一致
- 高光白带 `opacity 0.18–0.3`，位置在顶部弧形
- 循环幅度 3–5%，单个循环 2.2–3s；整组看完一轮的感知窗口 6–8s
- 入场 `cubic-bezier(.22,1,.36,1)`，卡片延迟 60–120ms
- 眨眼用 `steps(1)`，4–4.5s；不要用循环 spring（会晕）
- 点缀色占比 <5%
- 每个 SVG 必须有 `@media (prefers-reduced-motion: reduce){ animation: none }`

## 仓库结构

```
motion-logo/
├── SKILL.md                        # 主入口：任务分级 + 11 步工作流 + 反例清单 + 4 条硬性规则
├── references/
│   ├── case-analysis.md            # 动效设计案例四步解读法（含 X/Twitter 抓取技巧）
│   └── motion-study-system.md      # 设计语言：构图/材质栈/动效词汇表/配色模型
├── assets/
│   ├── logo-template.svg           # 参数化单图标模板（{{TOKEN}} 占位）
│   ├── showcase-template.html      # 展示页模板（错峰入场，双主题）
│   └── readme/
│       ├── hero-zh.svg             # 本页顶部的标题图（中文版）
│       ├── hero.svg                # 英文版标题图
│       ├── method-zh.svg           # 四层 + 三拍说明图（中文版）
│       └── method.svg              # 英文版说明图
├── tools/
│   ├── svg2png.html                # 浏览器内批量导出 SVG → PNG，零依赖
│   └── validate-svg.ps1            # 交付前校验：XML/viewBox/圆角/动效/体积
└── examples/
    ├── knock-english/              # 完整实拍案例：6 方向 + 官网配色 + 交互场景
    │   ├── showcase.html
    │   ├── practice-preview.html
    │   └── logos/01..06.svg
    └── gallery/                    # 10 个虚构品牌，10 套动效词汇
        ├── showcase.html
        └── nimbus · ledger · sprout · byte · ember · pulse · orbit · ink · tempo · crumb (.svg)
```

## FAQ

**为什么输出 SVG 而不是 PNG？**
矢量可无限缩放、可动画、可版本管理、可 diff。需要位图时再导出，别一开始就锁死分辨率。

**怎么导出 PNG？**
打开 `tools/svg2png.html`。它在浏览器里用 Canvas 完成光栅化——不需要 ffmpeg、不需要无头浏览器、不需要任何子进程，也不用装东西。选好倍率（1–4×）和背景，单张下载或整包 ZIP。这条路径在沙箱环境里尤其重要：即使本机禁止启动任何原生二进制，转换照样能跑，因为活儿是在浏览器里干的，不是 shell。

**能在 Figma 里用吗？**
可以。SVG 直接拖进 Figma 就是可编辑矢量；`<style>` 里的动画 Figma 不执行，但图层结构（四层分组）能让你在 Figma 里重新打关键帧。

**动效会不会拖性能？**
每个图标只有 1–2 个 transform/opacity 动画，走合成层，一个页面放十几个也没问题。真正的问题是"太多动效抢注意力"，不是性能。

**会不会撞脸参考作品？**
技能把"不可迁移项"写死了：品牌名、文案、具体角色、原配色一律不许复用。案例里 6 个方向都是围绕新产品概念重新想的，配色来自用户自己的官网。

**为什么是 6 个方向，又不总是 6 个？**
数量随请求形态走：单一主标 3–4 个，一轮比稿 6 个，图标家族 6–12 个。6 是默认档，因为方向再少，模型就会给你同一个图形的几个参数变体。真正重要的不是数字，而是数字背后的规则——角色原型不重复、动作隐喻不重复、色相不重复。选哪个本来就是人的工作。

## License

MIT。随便用、随便改、随便商用，保留版权声明即可。

设计语言提炼自公开的动效设计作品，仅迁移抽象结构与节奏参数，不包含原作品的图形资产。

---

如果这个技能帮你省下了画图标的时间，给个 ⭐ 就行。
