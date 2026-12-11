<div align="center">

# xren-skills

**个人 AI Agent 工程与设计工作流技能集合（Agent Skills）**

覆盖 Figma 设计先行、网页逆向复刻、作品集截图归档、双端作品集发布、GitHub 源码交付审计与项目进度看板。

![Skills](https://img.shields.io/badge/Agent%20Skills-7-000000?style=flat-square)
![Install](https://img.shields.io/badge/CLI-npx%20skills%20add-00d4aa?style=flat-square)

[一键安装](#一键安装) · [技能列表](#技能列表) · [目录结构](#目录结构)

</div>

---

## 一键安装

安装全部技能：

```bash
npx skills add joeeei11/xren-skills
```

按需安装单个技能（以 `xren-github` 为例）：

```bash
npx skills add joeeei11/xren-skills --skill xren-github
```

---

## 技能列表

| Skill | 适用场景与核心能力 |
| --- | --- |
| [`Xren-Design-FigWright`](skills/Xren-Design-FigWright/SKILL.md) | 通过 Figwright MCP 执行 Figma 设计先行工作流：配色卡、视觉动效规范卡、A/B 视觉确认稿与截图自检守卫 |
| [`xren-github`](skills/xren-github/SKILL.md) | 初始化 Git、基于仓库事实生成/重构 README（含 21:9 封面生图提示词模板）、远程 GitHub 仓库体检、白名单源码审计与安全推送 |
| [`xren-portfolio`](skills/xren-portfolio/SKILL.md) | 整理项目作品集素材目录、规划截图故事板、Playwright 2x Retina 截图、视觉自检与生成素材索引 |
| [`xren-portfolio-publish`](skills/xren-portfolio-publish/SKILL.md) | 双受众作品集入库发布：25 MB 媒体校验、`web/data/projects.js` 与本地 `markdown/portfolio.md` 同步更新、审计并推送 Cloudflare Pages |
| [`xren-status`](skills/xren-status/SKILL.md) | 创建并维护面向项目负责人的简洁中文进度看板 `PROJECT-STATUS.md` |
| [`Xren-web`](skills/Xren-web/SKILL.md) | 两阶段浏览器取证拆解在线交互网站（布局、CSS Token、动效与 WebGL/Canvas）并进行零构建原生 HTML/CSS/ES Modules 复刻 |
| [`xrenfronted`](skills/xrenfronted/SKILL.md) | 从前端源码压缩包（`.zip`）搭建隔离本地工作区、本地预览、Git 跟踪与干净交付包重新打包 |

---

## 目录结构

```text
xren-skills/
├── .gitignore
├── README.md
└── skills/
    ├── Xren-Design-FigWright/
    ├── Xren-web/
    ├── xren-github/
    ├── xren-portfolio/
    ├── xren-portfolio-publish/
    ├── xren-status/
    └── xrenfronted/
```
