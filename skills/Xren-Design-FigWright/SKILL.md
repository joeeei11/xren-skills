---
name: Xren-Design-FigWright
description: >-
  Guides design-first UI workflows in Figma via Figwright MCP: creating Color
  Palette Cards, Visual & Motion Spec Cards, and multi-variant UI mockups
  before frontend implementation, while avoiding common Figwright batch layout
  pitfalls. Use when the user asks to design UI or spec cards in Figma first.
---

# Figma Design-First Workflow (Figwright MCP)

## Standard Deliverable Order
When designing a new component, navbar, or page section in Figma before coding:
1. **Board 1 — 配色卡 (Color Palette Card)**: Core neutrals, glass/surface tokens, and restrained semantic colors.
2. **Board 2 — 视觉与动效规范卡 (Visual & Motion Spec Card)**: Geometry/spacing, typography scale, elevation/glass parameters, motion curves, and platform contracts.
3. **Board 3+ — 视觉确认稿 (Mockup Boards)**: Concrete desktop/mobile states (and A/B alternatives when architecture is still open) for user selection before touching production code.

## Multi-Section Iterative Delivery
When redesigning a multi-section page (landing page, dashboard, etc.):
- **Iterate one section at a time**: Never rush all sections into one mega-board; complete Figma A/B → user approval → code implementation for one block before starting the next.
- **Show real micro-UI, not empty boxes**: Embed concrete product UI previews (diff snippets, spec tables, status bars, schematic previews) inside feature/step cards so A/B options have genuine visual craft.
- **Default to authentic showcase copy for personal portfolios**: Avoid agency/freelance sales clichés (e.g., SLA, milestone billing, booking CTAs) unless the user explicitly requests commercial positioning.
- **Visual self-audit before presenting**: Inspect `get_screenshot` PNGs via `read_file` specifically for orphan CJK headline characters (e.g., a single trailing word wrapped onto line 2) and mismatched sibling card heights (`layoutSizingVertical: "FILL"`).

## Figwright `batch` Guardrails
- **Always pass `fills: []`** on transparent auto-layout wrapper frames; omitting `fills` defaults to opaque `#FFFFFF`.
- **Always pass `layoutSizingHorizontal: "HUG"` / `layoutSizingVertical: "HUG"`** on auto-layout frames that should shrink-wrap content; omitting them leaves default `100×100` FIXED bounds and clips text.
- **Size `batch` dynamically to avoid sandbox timeouts**: Keep batches under ~25 ops on empty pages, and **<= 12–15 ops** on dense pages (300+ nodes) or when calling `set_effects` / loading new font weights. Avoid setting `layoutSizingVertical: "FILL"` on a child inside a freshly created `HUG` horizontal frame in the same batch (use uniform `FIXED` height or a follow-up op).
- **Avoid emoji-prone Unicode symbols** (such as `▶`) in Figma text nodes on Windows; prefer plain ASCII (`>`) or vector shapes so system fallback fonts don't inject colored emoji.
- **Use real newline characters** in `characters` (never escaped `\\n`), and pass `rotate_nodes` as `{ nodeIds: ["$N"], rotation: deg }`.
- **Always verify visually**: Call `get_screenshot` on every created board and inspect the PNGs via `read_file` before presenting to the user.
