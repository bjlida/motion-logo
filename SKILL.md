---
name: motion-logo
description: 动效 Logo 设计技能（animated logo / mascot icon skill）。提炼"Figma Motion Study"类动效作品的通用设计语言（squircle 图标 + 渐变底 + 光泽高光 + 吉祥物剪影 + 发光五官的四层材质栈；错峰入场 + 呼吸循环 + 弹性点缀的动效手感），从产品信息或参考案例出发，生成原创动效 Logo SVG、展示页与交互场景预览，并支持按品牌官网截图对齐配色。触发场景：设计 logo、app 图标、favicon、吉祥物图标、动效图标、动画图标；解读并借鉴动效设计案例（X/Twitter、Dribbble 链接或截图）；给现有 logo 改配色/改手感/做展示页/做启动页或场景预览；为 README 或作品集生成图标画廊。Use when the user asks for a logo, app icon, mascot icon, animated icon, or to read a motion design case and borrow its structure and feel.
agent_created: true
---

# Motion Logo Skill · 动效 Logo 设计技能

**这是一个技能项目**——一个教 AI Agent 设计动效 Logo 的 agent skill，不是一套现成的 Logo 素材库。仓库里的 SVG 是示范输出，用来证明方法可行、也用来当起点改。

从参考案例或产品概念出发，产出**可直接使用的动效 Logo**：独立 SVG（自带动效）+ 展示页 +（可选）交互场景预览。核心原则：**借结构与手感，不照搬品牌、图形与文案。**

## 何时使用

- 用户要求设计 logo / app 图标 / 吉祥物图标，且希望有动效
- 用户给出动效设计案例（X/Twitter、Dribbble 链接或截图）要求解读并借鉴
- 用户要求对已有 logo 改配色、改手感、做展示页或场景预览

## 工作流

### 1. 澄清需求（一次性问齐）

必需要素：品牌名、行业/用途、核心概念（一词概括）、已有品牌色或官网截图（可选）、使用场景（app 图标/网页/社交媒体）。用户已给足信息时直接进入下一步，不要反复追问。

**数量按需收敛，不要一律 6 个**：

| 请求形态 | 方向数 | 说明 |
|---|---|---|
| 单一主标（"给我个 logo"） | 3–4 | 够对比、不浪费；用户要求"多来几个"再扩 |
| 品牌定调 / 首轮比稿 | 6 | 默认档位 |
| 图标家族、画廊、案例集 | 6–12 | 必须彼此不同行业或不同动作隐喻 |

### 2. 案例解读（仅当有参考案例时）

按 `references/case-analysis.md` 的四步法执行：一句话总结 → 好看在哪 → 用了什么技术 → 如何复用。产出"可迁移结构清单"（构图、材质层、动效词汇），明确标注哪些是观察、哪些是推断。

### 3. 概念发散

围绕品牌核心概念发散方向，**彼此不同**（不是同一图形的参数微调）。每个方向一句话说明概念与动效特点，并回答"为什么这个角色能代表这个产品"。选定推荐项并说明理由。

### 4. 生成 SVG Logo

以 `assets/logo-template.svg` 的**分层顺序与 `<style>` 块**为骨架（剪影按方向重画，不要只改颜色）。强制遵守：

- `viewBox="0 0 100 100"`，图标主体位于 6..94 区域，squircle 圆角 rx≈24
- 四层材质栈（详见 `references/motion-study-system.md`）：渐变底 → 光泽高光 → 吉祥物剪影 → 五官表情
- 每个 SVG 内嵌 `<style>` 自带动效，并含 `prefers-reduced-motion: reduce` 降级
- 同一组的渐变饱和度/明度保持一致，冷暖交替排布
- 图形元素（腮红、眼睛、点缀球）必须落在剪影**内部或明确留白处**，不要飘在渐变底上——这是最常见的翻车点
- 文件名统一 `<序号>-<英文短名>.svg`（如 `01-keycap-cat.svg`），同组序号连续

**输出目录约定**（避免文件散落）：

```
<品牌名>-logo/
├── showcase.html          # 展示页
├── logos/01-xxx.svg       # 各方向
└── scene-preview.html     # 可选交互场景
```

### 5. 动效手感规范

动效词汇、时长与缓动全部按 `references/motion-study-system.md` 的参数表执行（呼吸 2.2–3s、眨眼 4–4.5s steps、错峰入场 60–120ms、循环幅度 3–5%）。每个图标内置 **1 个待机循环 + 1 个弹性点缀**（合计 ≤2 个运动元素），不要堆动效。

### 6. 展示页

基于 `assets/showcase-template.html` 生成展示页：网格卡片 + 错峰入场 + hover 反馈，每卡含概念说明与配色/动效标签。

舞台底色按 `references/motion-study-system.md` §1 的两档取**一个**：**默认浅色**（`#FAF7F0` 暖奶白 + `#FFFFFF` 卡片 + `#2F62E3` 强调），作品集/影棚语境才用深色（`#0B0F14`）。同一页不许混用；强调色必须随舞台换档（`#6C8CFF` 只能配深底，浅底用 `#2F62E3`）。

**卡片数超过模板内置的 12 个延迟档时，必须继续补 `nth-child` 延迟**，否则第 13 张起会失去错峰、抢占首位出现。

### 7. 品牌色对齐（当用户提供网站截图）

先读取截图（图像/视觉工具），提取三档色并映射：**主色 → 图标渐变主轴**；**深色 → 五官/线条/屏体**；**点缀色（少量）→ 腮红、天线球、星星等小元素**。同步更新展示页主题色。

三条硬约束：
- 点缀色占比 <5%，只用在小元素上，不要染背景
- 浅色底图标若用于白底页面，边缘要加深一档或加细描边，否则 squircle 会"溶"进背景
- 映射后在展示页标注色值出处（如"取自官网主按钮"）

### 8. 场景预览（可选加分项）

当 logo 服务于具体产品时，做一个自包含 HTML 交互场景（如输入练习卡、启动页），把 logo 作为角色嵌入并响应交互（完成时跳跃庆祝）。保持单文件、无外部依赖。

### 9. 校验（交付前必做，不要跳过）

```powershell
# SVG：XML 合法性 + 必备要素（viewBox / squircle / reduced-motion）
Get-ChildItem <logo目录> -Filter *.svg | ForEach-Object {
  try { [xml]$x=Get-Content $_.FullName -Raw -Encoding UTF8
    $c=Get-Content $_.FullName -Raw
    "{0} OK  vb={1} sq={2} rm={3}" -f $_.Name,
      ($c -match 'viewBox="0 0 100 100"'),
      ($c -match '<rect x="6" y="6" width="88" height="88" rx="24"'),
      ($c -match 'prefers-reduced-motion')
  } catch { "$($_.Name) XML_BAD $($_.Exception.Message)" }
}
# HTML：代码围栏/标签闭合平衡
```

XML 不合法最常见三个原因：属性值里漏引号、`&` 未转义成 `&amp;`、`<style>` 里写了 `>`/`<` 组合。

### 10. 交付

用 present_files 呈现展示页 + 推荐方案的 SVG 源文件；正文总结设计决策与后续可选项（尺寸导出、组件化、场景接入）。

### 11. 位图导出（仅当用户明确要 PNG/JPG）

**先判环境，再选通路**——不要默认 `ffmpeg` / 无头浏览器可用。

| 环境 | 通路 | 判断方法 |
|---|---|---|
| 能创建子进程 | `rsvg-convert` / `magick` / 无头浏览器截图 | 试跑 `--version`，能返回版本即可 |
| **不能创建子进程**（沙箱、受限主机、`AccessViolation`） | **浏览器内 Canvas 导出**，用 `tools/svg2png.html` | 见下方"进程不可用"三步判定 |

**进程不可用时的三步判定**（按顺序，任何一步命中就换浏览器方案）：

1. `bash -c 'echo ok'` 返回空输出 + 退出码 `-1073741819`（0xC0000005）→ 宿主拦截了 `CreateProcess`。
2. PowerShell 里 `& git --version` 抛 `System.AccessViolationException`，栈顶是 `Microsoft.Win32.NativeMethods.CreateProcess` → 同上，是拦截实现的问题，**不是磁盘上的程序坏了**，重装 ffmpeg/浏览器都不会好。
3. `Add-Type` / `Assembly.Load*` / `Start-Process` / `Invoke-CimMethod Win32_Process Create` 被安全策略直接拒绝 → 动态加载与进程创建都在白名单外，纯托管渲染（WPF `RenderTargetBitmap`）也一起没了。

三条都中，说明这台机器**没有任何本机渲染能力**，别再花时间试 origin 方案。

**浏览器方案怎么做**：用 `tools/svg2png.html`。

```bash
# 通过本地 HTTP 打开时页面会自动抓取仓库里全部 SVG
python -m http.server 8000    # 若 python 也不可用，直接让用户双击打开 HTML
```

- 页面在 `http(s)` 下自动 `fetch` `MANIFEST` 里的 21 个 SVG，打开即成品；`file://` 下浏览器禁止同目录读取，会降级为手动选择/拖拽。
- **页面自带 21 个 SVG 的 base64 内嵌副本**（`<script id="embedded-data">`），所以处在临时路径、`file://`、甚至断网时也能直接渲染——这是预览面板里的默认通路。改过 SVG 之后跑一次 `tools/build-embed.ps1` 重建内嵌数据。
- 渲染核心：`normalizeSvg()` 统一 `viewBox`/`width`/`height` → base64 data URI → `Image` → `canvas.drawImage` → `toBlob('image/png')`。全程单进程、零依赖。
- 导出规格：1/2/3/4 倍率（默认 2×）、透明/白/浅灰/深色/自定义底色、单张下载 + store 模式 ZIP 打包（`makeZip()` 自带 CRC32，不引第三方库）。
- **不要用 blob URL 喂 canvas**：`file://` 页面的 blob 会继承 opaque origin，导致 canvas 被污染、`toBlob` 抛 SecurityError。必须走 `data:image/svg+xml;base64,`。

**为什么这条比原来更好**：ffmpeg/截图方案依赖本机二进制，换台机器就废；浏览器方案依赖的是"用户有浏览器"这个更硬的假设，且渲染质量用的是浏览器自己的 SVG 引擎，渐变、圆角、字体度量天然一致。

## 交付前自检（逐条打勾，缺项就回去补）

| # | 检查项 | 判定 |
|---|---|---|
| 1 | 每个图标有 4 层：渐变底 / 光泽高光 / 剪影 / 五官 | 少一层即不通过 |
| 2 | 所有图形元素落在剪影内或留白区，无"飘着的腮红" | 目视 |
| 3 | 每图标动画元素 ≤2，且有 `prefers-reduced-motion` | 计数 + 正则 |
| 4 | 同组圆角、尺寸、间距完全一致；冷暖交替排布 | 目视 |
| 5 | 缩到 32px 仍能认出剪影与眼睛 | 浏览器缩小看 |
| 6 | 展示页卡片数与 `nth-child` 延迟档数匹配 | 计数 |
| 7 | 没有复用参考案例的品牌名、文案、具体图形 | 逐项对照 |
| 8 | 每个方向的"为什么这个角色代表这个产品"能一句话答上 | 答不上就删 |

## 硬性规则

1. **原创性**：只迁移结构与手感；禁止复用参考案例的品牌名、文案、具体图形与配色方案（除非用户明确要求对齐其自有品牌色）。
2. **可访问性**：所有动效必须有 `prefers-reduced-motion` 降级。
3. **克制**：单图标动画元素 ≤2；待机循环周期 2.2–3s（词汇表为准），**整组所有图标"看完一轮各自动作"的编排总长控制在 6–8s 内**——注意这两句不矛盾：周期是单个图标的，6–8s 是整组错峰后的感知窗口。
4. **可缩放**：图形用几何图元与简单 path，避免依赖文本渲染的复杂字形；`<text>` 仅用于点题字母且需指定通用字体族。若该字母是识别关键（离开它就认不出），改用 path 绘制。

## 已知限制（别踩）

- **SVG 用 `<img>` 引入时**：内部 CSS 动画会跑，但 JS、外部字体、外部 CSS 都不会加载。所以不要在设计里依赖 webfont；`<text>` 只靠系统字体族兜底。
- **`transform-box: fill-box`** 必须显式写，否则 `transform-origin: center bottom` 在很多浏览器里会以整个 viewBox 为参照，动效跑偏。
- **`color-mix()`** 在 2022 年前的浏览器里会让整条声明失效。展示页若要兼容旧环境，用预计算好的 rgba 替代。
- **多图标同页**时，各 SVG 内部的 `id`（渐变）互不冲突，但**同一页面内联多个 SVG 会冲突**——内联时必须给 id 加前缀。
- **不要假设本机能跑 native 二进制**。受限沙箱里 `ffmpeg` / `python` / `node` / 无头浏览器全都起不来，症状是退出码 `-1073741819` 或 `System.AccessViolationException`。遇到就先执行第 11 步的三步判定，别反复重装工具。位图导出走 `tools/svg2png.html`。
