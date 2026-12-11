---
name: xren-github
description: Initialize Git, create or refresh a fact-based README (including 21:9 hero banner prompt generation), audit existing remote GitHub repositories, verify a source-only delivery set, and safely push to GitHub. Use when the user asks to initialize a repository, audit or refresh an already-uploaded GitHub repo's README, generate a repo cover banner prompt, check what will be uploaded, or push source code to GitHub.
---

# Xren-Github

Prepare a clean, private-by-default source delivery. The delivery set contains
source needed to build or test the project plus essential delivery metadata. It
does not contain development-process records, local data, secrets, or generated
output.

## Scope And Authority

- Initialize local Git when the project is not already a repository.
- Create or refresh the root `README.md` from repository facts. Read
  [README guidelines](references/readme-guidelines.md) before writing it.
- Stage only the approved delivery set. Never use `git add .` or `git add -A`.
- A GitHub repository creation, remote change, commit that includes new files,
  or `git push` requires a final user confirmation after the exact target and
  staged file list are shown. The user may approve all listed operations in one
  reply.
- Never create a public repository, a release, a tag, or a force push unless
  the user explicitly asks for that exact action.

## Inspect First

1. Read the project's `AGENTS.md`, `AGENTS.md`, README, product documents,
   package/build manifests, test commands, and current Git state. Follow any
   stricter project rule.
2. Determine whether Git exists, the active branch, configured remotes, and
   whether the working tree already contains staged or tracked files.
3. Identify the project language, runnable entry points, build/test commands,
   and source roots from facts. Do not guess them from directory names alone.

If the repository already has a remote or staged changes, report that fact
before changing it. Preserve the user's existing staging area; do not reset,
unstage, overwrite, or delete files to make the delivery look clean.

## README Before Delivery

Create or update only the root `README.md`. Its claims, commands, platform
support, privacy statements, and screenshots must be supported by the current
repository. Verify relative links and runnable commands before delivery.

Use Chinese, English, or bilingual text to match the existing project and the
user's request. A README is mandatory delivery metadata even though internal
development documentation is excluded.

## Build A Delivery Allowlist

Use an allowlist, not a blacklist. Include only files that are necessary to
read, build, run, test, or distribute the source project:

- application and library source roots discovered during inspection;
- test source when it belongs to the project;
- required build, dependency, formatting, and test configuration;
- root `README.md`, `.gitignore`, `.gitattributes`, and an existing license;
- a minimal CI configuration only when it directly runs the verified project
  checks and the user has not excluded CI.

Exclude by default:

- `.env`, `.env.*`, secret/credential/key/certificate files, local databases,
  user uploads, backups, logs, and machine-specific settings;
- technical/engineering documentation, development/process records, and Office
  documents: `docs/`, `GLOSSARY.md`, ADRs, guides, manuals, `.work/`,
  `.decisions/`, `AGENTS.md`, `CONTEXT.md`, `PROJECT-STATUS.md`, agent folders,
  prompts, planning notes, handoff files, and `*.docx`, `*.doc`, `*.pdf`,
  `*.pptx`, `*.xlsx` (only root `README.md` and README-referenced media under
  `assets/` are included by default; never place README media inside `docs/`);
- dependency directories, virtual environments, caches, coverage, build output,
  screenshots, recordings, archives, and other generated binaries.

When a file is ambiguous, exclude it and show it to the user as an optional
addition. Do not treat a broad directory such as `docs/` or `.github/` as safe
without checking each candidate against the allowlist.

## Audit Before Staging And Push

1. Check the full tracked-file inventory (`git ls-files`) AND staged files, not
   only secrets. Explicitly flag any tracked or staged `docs/`, `GLOSSARY.md`,
   `*.docx`, `*.doc`, `*.pdf`, `*.pptx`, `*.xlsx`, or other excluded files; if
   any are present, stop and report their paths and categories before pushing.
2. Check candidate files for secrets without printing secret values. Inspect
   filenames and use an available secret scanner or pattern scan that reports
   only paths and rule names.
3. Stage only explicit allowlisted paths. Then inspect
   `git diff --cached --name-only` and `git diff --cached --stat`.
4. Reject the delivery when the staged set includes an excluded file, an
   unverified README claim, a real credential, personal data, or a generated
   artifact. Explain the category and leave the files untouched.

## Initialize And Deliver

After inspection and a clean audit:

1. If necessary, run `git init -b main`; otherwise preserve the existing
   repository and branch.
2. Create the fact-based README, stage the explicit allowlist, and prepare a
   descriptive initial commit. Do not commit until the final confirmation when
   the commit would include new files.
3. Resolve the GitHub destination:
   - use an existing remote only after showing its URL;
   - otherwise ask for a GitHub repository URL, or ask whether to create a
     **private** repository with `gh repo create`.
4. Present this final checklist and wait for a clear approval:

   ```text
   GitHub target: <owner/repository or URL>
   Visibility: private | existing setting
   Branch: <branch>
   Commit: <message>
   Files to upload: <explicit allowlisted paths>
   README: verified | remaining issue
   Sensitive-file audit: passed | blocked with categories
   Action: create remote if needed, commit, and push
   ```

5. Only after approval, create the private remote if requested, commit the
   displayed set, push the displayed branch, and verify the remote branch.

## Remote Repository Audit & README Refresh

When the user shares an already-uploaded GitHub repository URL (`https://github.com/<owner>/<repo>`) and asks to audit it or organize/refresh its `README.md`:

1. **Read-Only Remote Inspection**: Inspect the remote repo without mutating the current workspace using `gh repo view <owner>/<repo>` and `gh api repos/<owner>/<repo>/git/trees/<branch>?recursive=1`. Read the remote `README.md` and build/dependency manifests (`pyproject.toml`, `package.json`, etc.) via `gh api ... -H "Accept: application/vnd.github.raw"`.
2. **Gap Diagnosis & Draft**: Audit against [README guidelines](references/readme-guidelines.md) (missing 21:9 hero banner, missing light-aesthetic vector `assets/system_architecture.svg`, vertically stacked raw screenshots that should be 2-column Markdown tables, missing verified tech-stack badges, or unverified claims). Produce a refactored `README.md` draft and, when appropriate, a custom `assets/system_architecture.svg`.
3. **Hero Banner Prompt Handoff**: If the repo lacks a polished top banner (`assets/banner.jpg`), proactively generate a ready-to-use 21:9 industrial whitepaper image prompt following the template in [README guidelines](references/readme-guidelines.md) and wait for the user's generated image before pushing.
4. **Isolated Shallow-Clone Delivery**: Only after presenting the standard final confirmation checklist and receiving explicit user approval, shallow-clone into a temporary scratch folder (`git clone --depth 1 --branch <branch>`), copy and explicitly stage only the approved files (`README.md`, `assets/banner.jpg`, `assets/system_architecture.svg`, etc.), audit, commit, push, and verify via `git ls-remote --heads origin <branch>`.

## Completion Report

Report only the repository URL, branch, commit, number of uploaded files,
README verification result, and sensitive-file audit result. If delivery was
blocked, report the next user decision required rather than attempting a bypass.
