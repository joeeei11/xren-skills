---
name: Xren-web
description: >-
  Dissects live interactive websites (layout, CSS tokens, micro-interactions,
  scroll choreography, and WebGL/Canvas shaders) via two-pass browser forensics
  and replicates them 1:1—including zero-build native HTML/CSS/ES Modules
  implementations with Three.js, GSAP, and Lenis. Use when the user shares a
  website URL and asks to reverse-engineer, break down, or replicate its hero,
  navigation bar, motion design, or visual effects.
---

# Web Motion Teardown & 1:1 Replication

A repeatable workflow for accurately reverse-engineering high-craft interactive
websites and rebuilding them faithfully without guessing from surface screenshots.

## Step 1: Pass 1 — Visual, Structural & Interactive Recon (Browser Subagent)

Delegate to the `browser` subagent at desktop `1440x900` to capture:
1. Initial preloader/entrance animation and resting state screenshot (inspect the
   screenshot directly with `read_file` once returned).
2. DOM hierarchy and computed styles for key regions (navbar, hero, sticky stage,
   canvas/media, custom scrollbars/rulers).
3. Tech stack & loaded assets (framework markers, `document.fonts`, `<canvas>`
   engines like Three.js/Pixi, smooth scroll like Lenis, GSAP/Framer Motion).
4. Live interaction states: hover micro-interactions, pointer movement effects,
   multi-point scroll states (e.g., `0 / 100 / 400 / 900px` + scroll up), and
   mobile responsive layout (`390x844`), restoring desktop `1440x900` at scroll top
   before finishing.

## Step 2: Pass 2 — Exact CSS & Bundle/Shader Forensics (Same Browser Tab)

Reuse the open browser subagent (`send_message`) to extract implementation-grade
details rather than approximating:
1. **Exact CSS rules** from `document.styleSheets`: `:root` fluid scaling
   (`font-size`), color/glass tokens, `backdrop-filter`, `mix-blend-mode`,
   `clip-path`, dynamic CSS variables, `@keyframes`, and responsive breakpoints.
2. **Exact JS & GLSL mechanics** from same-origin loaded bundles
   (`performance.getEntriesByType('resource')` + `fetch()`):
   - Animation parameters (stagger, duration, easing, scroll hysteresis/deadzones,
     scroll-progress ranges).
   - WebGL/Canvas architecture (instancing vs individual meshes, texture arrays,
     vertex deformation, per-card vs multi-pass FBO post-processing, uniforms,
     and key GLSL formulas).
   - **Sandbox fallback (when `page.evaluate` is restricted)**: Collect exact
     same-origin CSS/JS URLs in Pass 1 via `<head> <link>` and `networkRequests()`,
     then download the static bundles locally into `<artifactDir>/scratch/` and
     run a Node script to locate verbatim GLSL shaders, uniforms, and physics
     constants. Never settle for an approximate older replica when the user asks
     for 99% fidelity.

## Step 3: Deliver a Structured Teardown with Tiered Replication Plans

Present the breakdown in engineering layers:
1. **Tech Stack & Z-Index / Viewport Stack** (fixed canvas, sticky stage, blend
   layers, floating nav, overlays).
2. **Component-by-Component Mechanics** (exact CSS variables, timings, triggers).
3. **Two Replication Tiers**:
   - **Plan A (Lightweight MVP)**: Fast, high-ROI single-pass approximation.
   - **Plan B (Flagship 1:1)**: Full architecture (e.g., `DataArrayTexture` +
     `InstancedBufferGeometry` + multi-pass FBO post-processing + fluid wake).
4. **Pitfall Checklist** (e.g., `mix-blend-mode` stacking-context isolation,
   `100svh` vs `100vh`, `dpr <= 2`, `.sr-only` clones for split text,
   `prefers-reduced-motion`):
   - **True RGB Spectral Dispersion**: Render cards into a transparent RGBA FBO
     (`clear(0,0,0,0)`) and accumulate per-channel `vec3 cover` alongside `colour`
     so rainbow fringes stay vivid instead of muddying against an opaque white
     clear color.
   - **Selective Hollow-Outline Text over WebGL**: Output premultiplied true alpha
     from the canvas (`z-index: 2`), place solid fill text behind it (`z-index: 1`),
     and place `color: transparent; -webkit-text-stroke` above it (`z-index: 3`)
     driven by the same GSAP timeline for pixel-exact partial-character slicing.
   - **Frosted Glass Visibility**: Keep `rgba(255,255,255,0.45)` + `blur(18px) saturate(180%)`
     with a specular top inner highlight; avoid high white opacity (`>=0.7`) or
     auto-hiding on scroll down when the glass effect needs to stay visible over
     scrolling content.

## Step 4: Replicate Cleanly (Native Zero-Build When Requested)

When the user asks to replicate using a native stack:
1. Scaffold modular vanilla files (`index.html`, `styles/tokens.css`,
   `styles/main.css`, `js/*.js`) using native ES Modules and an `<script type="importmap">`
   for `three`, `gsap`, and `lenis` (avoiding paid plugins by writing clean
   zero-dependency helpers such as custom SplitText when needed).
2. Generate self-contained procedural assets (e.g., offscreen Canvas textures
   packed into `THREE.DataArrayTexture`) so the replica has zero broken hotlinks.
3. Explicitly flip Y rows when packing `ImageData` into `THREE.DataArrayTexture`.

## Step 5: Verify Live in Browser

1. Start a lightweight local HTTP server daemon serving the target directory
   (e.g., `python -m http.server <port> --directory "<path>"`).
2. Delegate to a `browser` subagent to check console/WebGL errors, preloader
   handoff, hover/scroll micro-interactions, and mobile responsive view.
3. If the user takes over the browser tab, stop browser automation immediately
   and leave the local server running for their hands-on inspection.
