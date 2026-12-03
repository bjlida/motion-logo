# Motion Logo Skill

[简体中文](README.zh-CN.md) · **English**

<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="Motion Logo Skill: an agent skill for designing animated mascot logos, shown with four specimen icons on a keyline board">
</p>

> **This is a skill project, not a logo pack.** The repo *is* an agent skill — a folder of instructions that teaches an AI agent how to design animated logos. It takes the "grid of glossy mascot app icons on a black stage" look and turns it into reusable structural rules and motion parameters, so an agent produces original logos at that level instead of a generic gradient blob. The icons in the gallery below are what the method outputs: proof that it works, and starting points you can copy.

![Agent Skill](https://img.shields.io/badge/Agent%20Skill-motion--logo-2F62E3?style=flat-square)
![Format](https://img.shields.io/badge/output-SVG%20%2B%20HTML-1B2E6E?style=flat-square)
![Dependencies](https://img.shields.io/badge/dependencies-none-FFB020?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-2F62E3?style=flat-square)

Plain Markdown plus SVG/HTML templates. No dependencies, no build step. Drop it in and any agent that can read files can use it.

[Gallery](#gallery) · [The method](#the-method) · [Install](#install) · [Prompts](#prompts-to-paste-into-any-ai-agent) · [Case study](#case-study-敲着学英语)

---

## Gallery

Ten fictional brands, one icon each — **the same four-layer structure, different palettes and different motion vocabulary**. Every SVG animates on its own; open one in a browser to see it breathe, float, and blink. The full staggered-entrance page is [`examples/gallery/showcase.html`](examples/gallery/showcase.html).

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

| Brand | Concept | Palette | Motion |
|---|---|---|---|
| **Nimbus** | Weather that waits for you — a cloud that naps | Sky blue + sun yellow accent | `float 3s` + `blink 4.2s` |
| **Ledger** | Expense tracking without the lecture | Amber gold + teal accent | `breathe 2.6s` + `blink 4.4s` |
| **Sprout** | Habit tracking — a streak that's still alive | Leaf green + sun orange | `breathe 2.8s` + `sway 2.6s` |
| **Byte** | A terminal with a face; tool-like, not cold | Slate + mint | `blink 4.5s` + `caret 1s` |
| **Ember** | Camping guide — the fire after the climb | Ember orange → red | `flicker 2.6s` + `pulse 2.2s` |
| **Pulse** | Heart-rate sessions; the beat is the interface | Rose | `heartbeat 1.6s` + `pulse 2.2s` |
| **Orbit** | Focus timer — one planet, one moon | Violet → indigo | `breathe 3s` + `orbit 9s` |
| **Ink** | Handwriting notes; one drop on the page | Teal | `squash 2.8s` + `blink 4.4s` |
| **Tempo** | Music practice; a note that taps back | Magenta → purple | `bounce 1.2s` + `pulse 2.6s` |
| **Crumb** | Baking recipes; something warm in the oven | Terracotta | `breathe 2.8s` + `steam 3.2s` |

These aren't parameter tweaks of one shape: a cloud, a coin, a seedling, a terminal, a flame, a heart, a planet, an ink drop, a music note, a loaf. Each **earns** its motion from what the character physically is — fire flickers, water squashes, a heart beats twice, a note keeps time, a planet orbits. That's the rule the vocabulary table encodes: pick the motion from the character's physics, not from what looks cute. All brands are fictional; they exist to show the system carrying across categories.

## Why this exists

Ask an AI for "a logo" and you usually get one of three things: a generic letterform, a gradient rounded square, or a shape that looks busy but has no idea behind it. The problem isn't that the model can't draw. It's that there's no standard to design against and no way to check the result.

motion-logo breaks the process into steps an agent can actually follow and parameters it can actually verify.

| Without the skill | With motion-logo |
|---|---|
| One option, judged purely on vibes | 3–12 **genuinely different** directions, each with a stated rationale |
| Inconsistent radii, spacing, sizes | Fixed `viewBox`, squircle radius, and safe area — order first |
| Motion either piled on or missing | 1 idle loop + 1 accent per icon, with hard numbers |
| A new style every conversation | Four-layer material stack + three-tier color model — reproducible |
| Copies the reference artwork | Hard rule: borrow structure and feel only; redraw everything |

The design language is distilled from animated icon work in the vein of [@ktnr23](https://x.com/ktnr23)'s *Figma Motion Study*. **Only structure and timing are transferred** — none of the original artwork, palette, or copy ships in this repo.

## What you get

1. **A single SVG logo** — `viewBox="0 0 100 100"`, squircle base, four material layers, CSS animation inlined, `prefers-reduced-motion` fallback included. Works as a favicon, an app icon, or an avatar as-is.
2. **A showcase page** — directions side by side, staggered entrance, hover feedback, light and dark themes. Built for showing options to a team or a client.
3. **A scene preview** — the logo as a character inside a real product surface (onboarding, practice card, empty state) that reacts to interaction and celebrates.
4. **Brand color alignment** — hand it a screenshot of your site and it extracts primary / deep / accent, then maps them onto the icon layers.

## The method

One sentence: **order, four layers, three motion beats.**

<p align="center">
  <img src="./assets/readme/method.svg" width="100%" alt="Left: one icon built up in four cumulative layers — gradient base, gloss band, mascot silhouette, face. Right: the three motion beats — staggered entrance, idle loop, discrete accent">
</p>

- **Order** — multiple icons sit on an even grid with identical size, radius, and gutter. Gap ≈ 1/4–1/3 of tile width. The premium feel comes from alignment, not from how detailed any single tile is.
- **Four layers** — each icon is stacked bottom-up in four groups, so any layer can be keyframed independently.
- **Three beats** — an ease-out staggered entrance (60–120ms apart), a 2.2–3s idle loop at 3–5% amplitude, and one spring or `steps()` accent.

### The four-layer stack

| Layer | Job | How |
|---|---|---|
| ① Gradient base | Sets the key | Two stops, same or adjacent hue; saturation and lightness consistent across a set |
| ② Gloss highlight | Creates volume | Arced white band at the top, `opacity` 0.18–0.3 |
| ③ Mascot silhouette | Creates recognition | Geometric primitives, 50–60% of the tile area |
| ④ Face | Creates the soul | Eyes / mouth / blush, high contrast — **all contrast budget lives here** |

### Motion parameters (excerpt)

| Type | Name | Values |
|---|---|---|
| Idle | breathe | `scale 1→1.035`, 2.2–3s ease-in-out infinite |
| Idle | float | `translateY 0→-3px`, 3s |
| Idle | flicker | `scale 1.04 + rotate -2deg`, origin bottom, 2.6s |
| Idle | squash | `scale(0.97,1.04)`, origin bottom, 2.8s |
| Idle | bounce | `translateY 0→-4px`, 1.2s |
| Idle | heartbeat | `scale 1→1.07→0.99→1.045→1`, 1.6s |
| Idle | steam | `opacity .15→.6 + translateY +2→-4px`, 3.2s |
| Accent | blink | `scaleY 1→0.12`, 4–4.5s **steps(1)** |
| Accent | wag | `rotate ±6deg`, origin bottom, 2.2s |
| Accent | pulse | `opacity 1↔0.55`, 2.2s |
| Accent | orbit | `rotate 0→360deg`, 8–9s linear, origin at the planet centre |
| Page | staggered entrance | `opacity 0→1 + translateY 18px→0`, 0.7s `cubic-bezier(.22,1,.36,1)`, 60–120ms between cards |

Full vocabulary in [`references/motion-study-system.md`](references/motion-study-system.md).

## Install

### Option 1 — clone (recommended)

Where it goes depends on the agent. WorkBuddy and Claude Code both auto-index a skills directory; Codex does not have one, so it needs a pointer in `AGENTS.md`; 豆包 has no filesystem at all.

| Agent | Clone into | How it gets picked up |
|---|---|---|
| **WorkBuddy** | `~/.workbuddy/skills/motion-logo` | Skills directory is indexed on launch. User scope, available in every project. |
| **Claude Code** | `~/.claude/skills/motion-logo` | Same auto-index. Invoke as `/motion-logo`, or just describe a logo task. Use `.claude/skills/motion-logo` for project scope. |
| **Codex CLI** | `skills/motion-logo` (any path works) | No skills directory. Codex reads `AGENTS.md`, so add the block from **C** and point it at the cloned `SKILL.md`. |
| **豆包 / Doubao** | — | Chat-only, no filesystem. Skip the clone and paste the spec in, per **B**. |

```bash
# WorkBuddy — user level
git clone https://github.com/bjlida/motion-logo.git ~/.workbuddy/skills/motion-logo

# Claude Code — user level
git clone https://github.com/bjlida/motion-logo.git ~/.claude/skills/motion-logo

# Claude Code — project level
git clone https://github.com/bjlida/motion-logo.git .claude/skills/motion-logo

# Codex CLI — project level; then reference it from AGENTS.md (see prompt C)
git clone https://github.com/bjlida/motion-logo.git skills/motion-logo
```

Windows PowerShell:

```powershell
# WorkBuddy
git clone https://github.com/bjlida/motion-logo.git "$env:USERPROFILE\.workbuddy\skills\motion-logo"

# Claude Code
git clone https://github.com/bjlida/motion-logo.git "$env:USERPROFILE\.claude\skills\motion-logo"

# Codex CLI
git clone https://github.com/bjlida/motion-logo.git skills\motion-logo
```

> After cloning, confirm `SKILL.md` starts with frontmatter containing `name: motion-logo`. WorkBuddy and Claude Code index their skills directory on next launch — no extra configuration. Codex needs the one-time `AGENTS.md` entry from **C**.

### Option 2 — skip installation

No filesystem access? Paste the contents of `SKILL.md` and `references/motion-study-system.md` into the conversation and treat them as the working spec. See prompt **B** below.

---

## Prompts to paste into any AI agent

Copy one of A / B / C to set the skill up. D is the everyday trigger.

### A. Universal install instruction

Works with any agent that can run shell commands: Claude Code, Codex CLI, Gemini CLI, Cursor, Windsurf, Cline, WorkBuddy, OpenHands.

```text
I want to install an Agent Skill called motion-logo, used for designing animated
logos and app icons.

Please do the following, in order:
1. Clone https://github.com/bjlida/motion-logo.git into a folder named
   motion-logo:
   - WorkBuddy: ~/.workbuddy/skills/motion-logo
   - Claude Code: ~/.claude/skills/motion-logo
     (project scope: .claude/skills/motion-logo)
   - Codex CLI: skills/motion-logo, then add the reference block from prompt C
     to AGENTS.md — Codex will not pick it up otherwise
   - Any other agent: wherever that agent keeps skills/rules
2. Read motion-logo/SKILL.md, confirm the frontmatter contains name: motion-logo,
   and verify the files under references/ and assets/ are all present.
3. Report back: the absolute install path, the file list, and the exact conditions
   under which you will load this skill.
4. From now on, whenever a request involves designing a logo, app icon, mascot,
   animated icon, interpreting a motion design case, or recoloring an existing
   logo, read SKILL.md first instead of improvising from memory.
```

### B. Agents without filesystem access (ChatGPT / Claude web / Doubao / Kimi)

Inject the spec as context — for chat-only environments:

```text
Below is the complete spec for a "motion logo design" skill. Treat it as the
default workflow for this conversation. Do not summarize it, do not restate it —
just follow it. Every "must" in the spec is a hard constraint.

--- SKILL.md begins ---
(paste the full text of SKILL.md here)
--- SKILL.md ends ---

--- Design system begins ---
(paste the full text of references/motion-study-system.md here)
--- Design system ends ---

Now start with this task: <your request here>
```

> Tip: if the text is too long to paste, `motion-study-system.md` alone (the parameter tables) is enough. `SKILL.md` is just the process and can be described in a sentence.

### C. Project-level injection (AGENTS.md / CLAUDE.md / .cursor/rules)

This is the step **Codex CLI requires** — it has no skills directory, so `AGENTS.md` is the only way it learns the skill exists. The same block works for Claude Code (`CLAUDE.md`), Cursor (`.cursor/rules`), and anything else that reads a project instruction file.

```markdown
## Motion Logo skill

When a task involves logos, app icons, mascots, animated icons, motion design case
studies, or recoloring an existing logo:
1. Read `skills/motion-logo/SKILL.md` and follow its workflow. Do not skip steps.
   (Swap in the real path: `.claude/skills/motion-logo/SKILL.md` for Claude
   Code project installs, `~/.workbuddy/skills/motion-logo/SKILL.md` for WorkBuddy.)
2. Take design parameters from `references/motion-study-system.md`: the four-layer
   material stack and the motion table.
3. Hard constraints: borrow structure and feel only; never reuse the reference work's
   artwork, brand, or copy; every SVG must include a `prefers-reduced-motion` fallback;
   at most 2 elements may animate at once per icon.
4. Validate the XML before delivering (parse it, or an equivalent check). Broken files
   are not deliverables.
```

### D. Everyday trigger, once installed

The same request, phrased for each agent's calling convention:

```text
# WorkBuddy — describe the task; the skill auto-loads from its skills directory
Use motion-logo to design 6 directions of animated icons for "<product>"
```

```text
# Claude Code — slash command
/motion-logo design an animated logo for a <industry> brand using the structure
from this case study
```

```text
# Codex CLI — no slash command; name the file explicitly
Read skills/motion-logo/SKILL.md and design 6 directions of animated icons for
"<product>"
```

```text
# 豆包 — after pasting the spec (prompt B); plain language is enough
按上面的规范，为「<产品>」设计 6 个方向的动效图标
```

---

## Workflow

The skill runs on **task tiers, not a fixed checklist**. Asking for a favicon should not drag you through a six-direction brand exploration — over-applying the process is the failure mode most design skills have.

| Tier | You ask for | Steps run | Output |
|---|---|---|---|
| **L1** single icon | "a favicon", "an avatar", "one icon" | 1 → 4 → 5 → 9 | 1 SVG |
| **L2** brand direction | "design a logo", "give me options" | 1 → 3 → 4 → 5 → 6 → 9 | 3–6 SVGs + showcase |
| **L3** full delivery | "the whole thing", "put it in the product" | 1–9 | + scene preview |
| **L4** revise | "recolor it", "too busy", "redo the showcase only" | whichever single step applies, then 9 | changed files |
| **L5** export | "PNG", "1024px version" | 11 | PNG / ZIP |
| **L0** read only | "why does this case look good" | 2 | transferable checklist |

When in doubt it takes L2 — the default tier, cheap enough and always yields something usable.

| Step | What happens | What you provide |
|---|---|---|
| 1 | Requirements, asked once; gaps filled with **stated** assumptions | Brand name, industry, concept, colors or screenshot, usage |
| 2 | Case analysis, four-step method, observation vs inference labelled | A link or screenshot |
| 3 | Diverge into 3–12 directions — the count follows the request | — |
| 4 | Generate SVGs: four layers, inline motion, ≤6 KB each | — |
| 5 | Apply the motion parameter table | — |
| 6 | Build the showcase page | — |
| 7 | Align brand colors from a screenshot | Site screenshot |
| 8 | Scene preview | "make it a `<scene>` preview" |
| 9 | Validate — script for structure, eyes for the rest | — |
| 10 | Deliver showcase + recommended SVG | — |
| 11 | Export bitmaps (only when asked) | Scale, background |

**The fastest way to start** — one sentence covering all five inputs, and it won't ask follow-ups:

```text
The brand is "TapEnglish", a web app for typing practice in English; the core idea is
"type it once, learn it once". Primary #2F62E3, deep #1B2E6E, accent orange #FFB020,
light blue-white background. Needs to work as an app icon and on the web. Give me 6
directions.
```

---

## What gets rejected

A skill is only as good as the things it refuses to ship. These are the shapes that look acceptable at a glance and are actually dead on arrival:

1. **Gradient orb with white text on it** — the archetypal AI logo; no character metaphor at all
2. **Blush or highlights floating on the gradient** instead of inside the silhouette — the layers weren't built
3. **Four animations on one icon** — rotate + float + breathe + twinkle; reads as noisy, not as effort
4. **Six "directions" that are one shape in six colors** — violates the one-rule-that-matters
5. **The product name set as `<text>`** as the main visual — font-dependent, blurs when scaled, may not load inside `<img>`
6. **An emoji or iconfont as the silhouette** — can't be layered, can't take the brand color, inconsistent across platforms
7. **A spring on a looping animation** — continuous overshoot, genuinely nauseating; springs belong to one-shot accents
8. **Card 13 arriving first** because the staggered delays stop at 12

### Checking the output

Two kinds of checks, deliberately separated:

```powershell
# structural: XML, viewBox, squircle radius, reduced-motion, animation count,
# gradient stops, file size, <title>, duplicate ids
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

The rest is **eyes only**, and the skill says so instead of pretending otherwise: whether the blush sits inside the silhouette, whether it still reads at 32px, whether the set looks like one family, whether any trace of the reference survived. A linter that claims to check those is lying.

---

## Case study: 敲着学英语

A real output from the skill. Everything is in `examples/knock-english/` if you want to open it alongside.

**Input**: one paragraph of requirements, one screenshot of the website, one reference case (Figma Motion Study).

**Process**: read the reference with the four-step method, extract the four-layer structure (squircle → gradient → gloss → mascot → glowing eyes) and the three-beat rhythm (staggered entrance / breathe / blink). Then diverge into 6 directions around "typing + learning English". Finally remap everything onto the three colors sampled from the site.

**Six directions**:

| # | Direction | Concept | Motion |
|---|---|---|---|
| 01 | Keycap Cat ★ | Cat ears on a keycap with the letter `a` — closest to "tap to learn" | breathe + blink |
| 02 | Typing Parrot | "Say it out loud", warm orange | float + wing flap |
| 03 | Ghost Cursor | The text cursor personified, playful | squash and rebound |
| 04 | ABC Robot ★ | Metal screen face + LED eyes, tool-like | pulse + antenna wag |
| 05 | Flame Sprout | Enthusiasm for learning | flicker |
| 06 | Twinkle Star | The moment of mastery, good as a reward icon | twinkle |

★ = chosen by the user, then rebuilt in the site palette: `#2F62E3` drives the gradient, `#1B2E6E` the facial features, and `#FFB020` appears only on blush and antenna tip (<5% of area).

<p>
<img src="examples/knock-english/logos/01-keycap-cat.svg" width="88" alt="Keycap cat">
<img src="examples/knock-english/logos/04-robot-abcs.svg" width="88" alt="ABC robot">
<img src="examples/knock-english/logos/02-typing-parrot.svg" width="72" alt="Typing parrot">
<img src="examples/knock-english/logos/03-ghost-keyboard.svg" width="72" alt="Ghost cursor">
<img src="examples/knock-english/logos/05-flame-sprout.svg" width="72" alt="Flame sprout">
<img src="examples/knock-english/logos/06-twinkle-star.svg" width="72" alt="Twinkle star">
</p>

**Two optional steps** that made the biggest difference:

- `showcase.html` — rebuilt in the site's light blue-white theme, 01/04 marked as selected, the other four demoted to alternates.
- `practice-preview.html` — the keycap cat dropped into a real practice card: per-letter input checking (untyped grey / current letter with a blue caret / correct deep blue / wrong with an orange squiggle). Finish the sentence and the cat hops, the status flips to `NICE ✓`, Enter loads the next one. Single file, zero dependencies.

The prompt that reproduces it:

```text
Use the structure and feel of the Figma Motion Study case to design an animated logo
for "敲着学英语", an English typing-practice site. Core concept: "type it once, learn it
once". [attach site screenshot] Match these colors.
First give me 6 different directions, then build a showcase for the one I pick, then
turn it into a sentence-practice scene preview.
```

---

## Prompt cookbook

Pick one, swap the product name.

**1. From scratch, with full information**

```text
Use motion-logo to design an animated logo for "Morning Read", a meditation and
morning-reading app. Core concept: "ten minutes a day". Primary: misty blue; deep
neutral; warm gold accents. Give me 6 directions and explain why each character
represents the product.
```

**2. One line only — let the agent fill the gaps**

```text
/motion-logo design a logo for "Fable", a children's story app. The motion should be
cute but not childish. Fill in whatever is missing with your best assumption and list
those assumptions at the end.
```

**3. Match an existing site**

```text
[attach site screenshot] This is the current look of my site. Recolor 01 and 04 to
match, and bring the showcase over to the same theme. Keep the accent color for small
elements only.
```

**4. Read the case first, then draw**

```text
I really like this motion piece [link/screenshot]. Start with the four-step reading:
one-sentence summary, what makes it good, how it was built, how to reuse it. Produce a
transferable checklist, then design one version for "<product>" from that checklist.
Do not reuse its artwork or copy.
```

**5. Deepen the chosen direction and export**

```text
01 is the one. Please: ① refine the eyes so it reads as "focused"; ② export PNGs at
1024/180/120/60; ③ add a favicon set including a 32px monochrome version.
```

**6. Scene preview**

```text
Turn this logo into a "focus timer" scene preview: single-file HTML, pomodoro
countdown, the cat hops when it finishes, status text changes. Keep my site's style.
```

**7. Fix the motion (too busy)**

```text
There's too much motion now and it's tiring. Tighten it per the restraint rules in
motion-study-system.md: keep one idle loop plus one accent per icon, drop everything
else, amplitude under 4%, and make the accent a discrete steps() blink rather than
a continuous float.
```

**8. Build a whole family**

```text
Using the same four-layer material and palette, make 8 functional icons: home,
courses, review, achievements, settings, search, notifications, profile. They should
read as one family at a glance, yet each function is instantly distinguishable.
```

**9. Redo only the showcase**

```text
Leave the logo alone. Rebuild the showcase as a dark-stage version with staggered card
entrance, concept notes, and motion tags on each card.
```

**10. Constrain by negation (more control)**

```text
Design an animated logo, but: no gradient spheres, no lettermarks, no heavy skeuomorphism,
no more than 2 elements animating at once, nothing borrowed from the reference. Show me
3 sketch directions before you build anything.
```

**11. Audit the skill itself before trusting it**

```text
Before drawing anything, audit this skill. Read SKILL.md, references/ and assets/ and report:
(1) any rule that contradicts another rule, (2) any step that has no verifiable output,
(3) placeholders in the templates that aren't documented, (4) anything that breaks when the
card count exceeds the built-in nth-child delays, (5) claims that are true in theory but
false in the browser. Fix what you find, then show me the diff.
```

That last one is worth running once whenever you edit the skill — this repo's own v1.1 came out of exactly that prompt.

---

## Cheat sheet

If you only remember a few lines, these are the ones to check against:

- Canvas `viewBox="0 0 100 100"`, art inside `6..94`, squircle `rx≈24`
- Gradients: exactly 2 stops, consistent saturation and lightness across a set
- Gloss band `opacity 0.18–0.3`, arced, top of the tile
- Loop amplitude 3–5%, single cycle 2.2–3s; the whole set reads as one pass within 6–8s
- Entrance `cubic-bezier(.22,1,.36,1)`, 60–120ms between cards
- Blink uses `steps(1)` at 4–4.5s; never a looping spring (it makes people dizzy)
- Accent color covers <5% of area
- Every SVG includes `@media (prefers-reduced-motion: reduce){ animation: none }`

## Repo layout

```
motion-logo/
├── SKILL.md                        # Entry point: task tiers, 11-step workflow, anti-patterns, 4 hard rules
├── references/
│   ├── case-analysis.md            # Four-step method for reading a motion design case
│   └── motion-study-system.md      # Composition / material stack / motion table / color model
├── assets/
│   ├── logo-template.svg           # Parameterized icon template ({{TOKEN}} placeholders)
│   ├── showcase-template.html      # Showcase template (staggered entrance, two themes)
│   └── readme/
│       ├── hero.svg                # The title block at the top of this page
│       ├── hero-zh.svg             # Same hero, Chinese copy
│       ├── method.svg              # Four-layer + three-beat explainer
│       └── method-zh.svg           # Same explainer, Chinese copy
├── tools/
│   ├── svg2png.html                # Batch SVG→PNG exporter, runs entirely in the browser
│   └── validate-svg.ps1            # Pre-delivery linter: XML, viewBox, squircle, motion, size
└── examples/
    ├── knock-english/              # Full worked example: 6 directions, brand recolor, live scene
    │   ├── showcase.html
    │   ├── practice-preview.html
    │   └── logos/01..06.svg
    └── gallery/                    # Ten fictional brands, ten motion vocabularies
        ├── showcase.html
        └── nimbus · ledger · sprout · byte · ember · pulse · orbit · ink · tempo · crumb (.svg)
```

## FAQ

**Why SVG instead of PNG?**
Vector scales infinitely, animates, versions, and diffs. Export raster at the end if you need it — don't lock the resolution in at the start.

**How do I export PNGs?**
Open `tools/svg2png.html` in a browser. It rasterizes with Canvas in the same page — no ffmpeg, no headless browser, no child processes, nothing to install. Choose a scale (1–4×) and background, then download one icon or the whole set as a ZIP. This matters in sandboxed environments where spawning native binaries is blocked: the conversion still works because the work happens in the browser, not the shell.

**Does it work in Figma?**
Yes. Drop the SVG into Figma and it arrives as editable vectors. Figma won't run the `<style>` animation, but the four-layer grouping lets you keyframe it natively in a minute.

**Will the motion hurt performance?**
Each icon runs 1–2 transform/opacity animations on the compositor. A dozen on a page is fine. The real problem is having too much motion competing for attention, not frame rate.

**Won't it look like the reference work?**
The skill hard-codes what must not transfer: brand names, copy, specific characters, and the original palette. In the case study, all 6 directions were invented for a new product, and the colors came from the user's own website.

**Why 6 directions — and why not always 6?**
The count follows the ask: 3–4 for a single mark, 6 for a round of options, 6–12 for an icon family. Six is the default because with fewer, models hand you parameter tweaks of one shape instead of real alternatives. What matters is the rule behind the number — no repeated character, no repeated motion metaphor, no repeated hue. Picking one is a human's job anyway.

## License

MIT. Use it, change it, ship it commercially. Keep the notice.

The design language is distilled from publicly shared motion work; only abstract structure and timing parameters are transferred. No original artwork is included.

---

If this saved you some icon-drawing time, a ⭐ is enough.
