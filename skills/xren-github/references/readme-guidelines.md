# README Delivery Guidelines

Use these rules when `xren-github` creates or refreshes the root README.

## Evidence First

Read repository instructions, existing README, product information, build and
package configuration, tests, and relevant source before writing. Every feature,
command, version, platform, privacy statement, link, and image path in the
README must have a repository fact behind it.

Do not invent releases, licenses, compatibility, metrics, badges, download
links, screenshots, performance claims, or product features. If a fact is not
available, omit it or state the limitation plainly.

## Showcase-First Structure (Tech & Results)

Focus on **technical capabilities and visual results**. Eliminate filler prose,
"intended reader" callouts (`目标读者`), tutorial hand-holding, and internal
TODO/apology notes (e.g., "待后续更新…"). Do not link to excluded local
technical docs (`docs/`, `GLOSSARY.md`, `*.docx`, `*.pdf`).

1. **Centered Hero Block** (`<div align="center">`):
   - Wide hero banner (`21:9`, e.g., `assets/banner.jpg`) **only when a
     polished banner exists** — never slap a raw screenshot or plain bare render
     at the top. If no banner exists yet, omit it or leave a single commented
     placeholder line.
   - Project title + one-line technical positioning + compact subtitle.
   - Fact-based `shields.io` tech-stack badges (`style=flat-square`).
   - One-line anchor navigation (`核心技术 · 系统架构 · 界面与效果 · 快速运行`).
2. **Core Technical Capabilities**: Compact table or crisp bullets highlighting
   verified engineering metrics, protocols, and safety/architecture boundaries.
3. **System Architecture**:
   - For multi-layer or dense architectures, author a **custom, high-contrast
     vector SVG** (`assets/system_architecture.svg`) using a clean modern light
     aesthetic (white canvas, subtle dot-grid, floating white cards with soft
     shadow, `#E2E8F0` borders, left accent bars, high-contrast bus bar) and
     embed via `<img src="..." width="100%" />`.
   - Avoid nested Mermaid `subgraph` flowcharts in GitHub READMEs (they render
     cramped, wide, and low-contrast).
4. **Visual Showcase Gallery**: Clean 2- or 3-column Markdown tables for UI
   screens, schematics, or outputs — no apologetic footnotes.
5. **Tech Stack, Quick Start & Directory Tree**: Verified commands and compact
   directory overview only.

## Hero Banner Prompt Standard (When User Generates a Banner)

When asked for an AI image-generation prompt for a GitHub hero banner (or when
refreshing a README that lacks `assets/banner.jpg`), output a ready-to-paste
**`21:9` industrial whitepaper left-text / right-visual** Chinese prompt
grounded in the repo's real tech stack and hardware/software subject:

```text
现代极简工业白皮书风格的开源项目宽幅封面 Banner，比例 21:9，干净的浅灰白色棚拍背景（#F8FAFC）搭配极淡的技术点阵底纹，采用左文右图黄金构图。

左侧排版区（占宽 45%，瑞士网格左对齐排版，字体锐利无错字）：
- 顶部浅蓝色圆角小胶囊标签，内嵌深蓝英文小字："<PROJECT · STACK · TAG>"
- 主标题采用粗体现代黑体，深岩灰色（#0F172A），两行排布：
  "<第一行主标题>"
  "<第二行主标题>"
- 副标题采用细黑体，灰蓝色（#475569）：
  "<核心技术能力一句话概括>"
- 底部并排三个精致的白底细边框圆角胶囊标签："<亮点1>"  "<亮点2>"  "<亮点3>"

右侧主视觉区（占宽 55%）：
<贴合该项目的真实硬件/软件/系统工业视觉主体，平滑过渡为蓝青色全息线框、波形或系统拓扑标注>

柔和棚拍轮廓光，干净微阴影，苹果工业设计质感，文字清晰工整，无水印，无多余乱码，8K 画质，比例 21:9
```

## Delivery Check

Before staging, validate Markdown structure, code fences, relative links, image
paths, and every command. **Store README visual assets under `assets/` (never
under `docs/`) and confirm every referenced image/SVG is tracked or staged in
the same commit** so GitHub never renders broken images. README content must not
reveal credentials, personal data, local paths, or internal planning records.
