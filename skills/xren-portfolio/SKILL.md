---
name: xren-portfolio
description: >-
  Organize a project's workspace for portfolio delivery, plan a narrative
  screenshot storyboard, capture 2x Retina screenshots via Playwright (or curate
  artifacts for non-Web projects), archive representative outputs and design
  boards, visually audit PNGs, and generate a portfolio/README.md asset index
  with copy suggestions. Use when the user asks to prepare portfolio assets,
  capture product screenshots, organize project folders for showcase, or turn a
  finished project into a portfolio case study.
---

# Xren-Portfolio

Turn any completed software project into a clean, presentation-ready portfolio asset pack (`portfolio/`) without breaking build/runtime paths or polluting Git history.

## Non-Negotiable Guardrails

1. **Inspect before mutating**: Always audit the workspace root and `.gitignore` first, present the folder plan and shot list to the user, and wait for confirmation before moving files or writing assets.
2. **Never break code or runtime paths**: Never move source roots (`backend/`, `frontend/`, `src/`), config manifests, runtime data folders, or asset folders referenced by code (e.g., `data/`, `public/`, `UpLoad Photo/`). Only tidy loose top-level archives (e.g., old `.zip` bundles → `archives/`) when the user agrees.
3. **Keep Git clean**: Always add `portfolio/` (and `archives/` if created) to `.gitignore` so large PNGs and legacy zips are never accidentally committed.
4. **Keep helper scripts out of the repo**: Write one-off Playwright capture scripts in the conversation's scratch directory, never inside the project workspace.
5. **Verify visually**: Always inspect representative output PNGs with `read_file` before reporting completion; never deliver unchecked blank, clipped, or low-contrast screenshots.

## Standard 5-Step Workflow

### Step 1: Audit Workspace & Propose Folder Plan (Read-Only)
1. List top-level files/folders and read `.gitignore` and `README.md` (plus `AGENTS.md` / `PROJECT-STATUS.md` if present).
2. Classify root entries into:
   - **Core source & build files** (untouched)
   - **Runtime data & code-referenced assets** (untouched)
   - **Process docs & scratch** (untouched)
   - **Loose archives / clutter** (optional move to `archives/`)
   - **New `portfolio/` directory** (numbered narrative subfolders)
3. Propose a numbered `portfolio/` structure adapted to the project's actual modules:
   ```text
   portfolio/
   ├── README.md                  # Asset index, specs, and recommended portfolio copy
   ├── 01-cover-and-overview/     # Hero / landing / global overview
   ├── 02-<core-module-a>/        # Core workflow screenshots
   ├── 03-<core-module-b>/        # Advanced / differentiating module screenshots
   ├── 04-showcase-outputs/       # Representative high-res generated outputs / results
   └── 05-design-and-arch/        # Figma boards, wireframes, or architecture diagrams
   ```
4. Propose a concise shot list (typically 8–14 high-signal frames) following the storytelling arc: **Overview → Core Workflow → Differentiating Features → Final Outputs → Design/Engineering Process**.
5. Ask the user to confirm 3 choices (with sensible defaults):
   - Folder scope (create `portfolio/` only vs also move loose root archives to `archives/`).
   - Data source for screenshots (**Mock / seeded demo data** for clean, full, privacy-safe visuals vs **live local data**).
   - Resolution (default **1440×900 @2x Retina → 2880×1800 PNG**; optional 16:9 `1920×1080` or mobile viewport).

### Step 2: Prepare Folders & Git Isolation
After user confirmation:
1. Create `portfolio/` and its numbered subfolders (and `archives/` if approved, moving only approved loose archives).
2. Update `.gitignore` to ignore `portfolio/` (and `archives/` if created).

### Step 3: Curate Existing Outputs & Design Artifacts
1. Scan the project's existing sample outputs, rendered artifacts, and Figma/design screenshot folders (e.g., `.scratch/*/figma/`, `docs/`, `assets/`).
2. Copy (never move) 4–6 diverse, high-resolution representative outputs into the outputs folder and key design boards into the design folder using consistent `MM-NN-short-slug.png` naming.

### Step 4: Automated 2x Retina Capture (Web Projects)
1. **Derive the capture script from project facts** — never hardcode routes from another project:
   - Read the frontend router, `package.json`, and any existing smoke/E2E tests (e.g., `ui_smoke.py`, Playwright specs) to reuse verified selectors, flows, and mock modes.
2. **Avoid port & browser pitfalls**:
   - Launch the frontend on a dedicated temporary port (e.g., `5198`) so any running local dev server on `5173`/`3000` is undisturbed, and always terminate the child process tree in a `finally` block.
   - Prefer system-installed browsers (`channel="msedge"` → `"chrome"` → bundled Chromium fallback) so Playwright never fails due to a missing `headless_shell` download.
   - Use `viewport={"width": 1440, "height": 900}, device_scale_factor=2` (or user-requested dimensions) and wait for images/animations (`400–600ms` settle delay after target locator is visible) before calling `page.screenshot(full_page=False)`.
   - Keep each step resilient (if an optional state like multi-version compare cannot be reached, fall back cleanly without aborting remaining shots).

> **Non-Web Projects (Desktop GUI / CLI / ML / Algorithm)**: Skip Playwright; instead curate before/after visual comparisons, evaluation charts, terminal/GUI captures provided or generated by scripts, and architecture diagrams into the same numbered `portfolio/` structure.

### Step 5: Visual Audit & Generate `portfolio/README.md`
1. Verify all expected files exist and are non-empty; visually inspect at least 3 key screenshots via `read_file` to confirm crisp rendering, balanced layout, no blank canvases, and high button/text contrast.
2. Write `portfolio/README.md` containing:
   - Resolution/format specs and total asset count.
   - Per-folder Markdown tables mapping `Filename | Scene Description | Recommended Portfolio Copy / Highlight`.
3. Report the completed folder changes, asset counts by section, and a clickable link to `portfolio/README.md`.
