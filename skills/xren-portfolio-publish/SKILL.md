---
name: xren-portfolio-publish
description: >-
  Ingest a completed project (assets folder, GitHub URL, optional promo video)
  into this dual-audience portfolio: curate media under Cloudflare Pages' 25 MB
  limit, update web/data/projects.js (or web/data/tools.js) and local
  markdown/portfolio.md, audit for secrets/local paths, and push the explicit
  web/ allowlist to origin/main for Cloudflare Pages auto-deploy.
---

# Xren Portfolio Publish

Repeatable publishing workflow for this dual-audience personal portfolio (`web/` Minimalist Flat static site deployed on Cloudflare Pages + local `markdown/portfolio.md` job-hunting archive).

## 1. Inspect & Curate Media
- Verify any promo video is strictly `<= 25 MB` (Cloudflare Pages free tier single-file cap); compress first if larger.
- Copy curated assets to `web/assets/<slug>/`:
  - `cover.jpg` or `cover.png` (21:9 industrial banner or crisp render)
  - `promo.mp4` (+ optional `video_cover.png` poster), always rendered with `preload="none"`
  - `gallery/` (4–5 high-signal PNG/SVG highlights: key UI screens, architecture SVG, schematics)
- Copy 3–4 representative figures to `markdown/assets/<slug>/` and record source provenance in `inbox/<slug>/source.md` (local only).

## 2. Update Dual Outputs
- **Web (`web/data/projects.js`)**: Append one entry using non-commercial showcase-first copy (`id`, `year`, `category`, `categoryEn`, `title`, `summary`, `highlightMetric`, `tags`, `hasVideo`, `coverImage`, `media[]`, 3 `kpis[]`, `overview`, 3–4 `highlights[]`, `artifacts[]`, `links`).
  - For Skill/App additions instead of full projects, append to `web/data/tools.js` (`skills` or `apps`).
- **Markdown (`markdown/portfolio.md`, local only)**: Append an interview-ready engineering case study (repo URL, architecture SVG, quantified metrics table, key technical pitfalls/decisions, 2-column UI preview).

## 3. Audit, Stage & Push
- Never run `git add .` or `git add -A`. Stage only explicit `web/` paths:
  `git add -- web/data/projects.js web/assets/<slug>/...`
- Run a pattern scan on edited JS files to block secrets or local Windows paths (`gho_|ghp_|sk-|BEGIN .*PRIVATE KEY|E:\\|C:\\`).
- Verify `git diff --cached --name-only` contains zero excluded files (`inbox/`, `markdown/`, `docs/`, `AGENTS.md`, `GLOSSARY.md`, `.agents/`).
- Commit and push `origin main`; Cloudflare Pages auto-deploys `web/` in ~30 seconds.
