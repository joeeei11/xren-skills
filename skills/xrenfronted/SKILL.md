---
name: xrenfronted
description: >-
  Set up an isolated local workspace from a frontend source zip bundle, guide local preview and Git tracking, and verify/re-pack a clean submission zip. Use when the user provides a frontend source archive (.zip) to modify, preview locally, and re-package for upload/submission.
---

# Xrenfronted：前端源码资源包二次开发与重打包工作流

将“拿到前端源码 `.zip` → 隔离目录建库 → 本地预览修改 → 构建校验与重新打包提交”固化为标准、可复用的三阶段工作流。

## 阶段一：初始化工作区（Bootstrap）

当用户提供一个初始前端源码 `.zip` 并准备开始修改时执行。

### 1. 只读探测压缩包（先查事实，不盲目解压）

不要直接解压到根目录。先用脚本只读检查 `.zip` 内容，确认以下 4 项事实：
- **顶层结构**：根目录是直接平铺 `package.json` / `src/`，还是外层套了一层目录？
- **技术栈与脚本**：读取 `package.json` 中的框架、包管理器锁文件、`dev` / `build` / `test` 脚本。
- **契约与内置文档**：是否存在 `frontend.manifest.json`（或其他 manifest）、自带 `AGENTS.md` / `README.md`。
- **工作区现状**：检查当前目录是否已有 `.env`、`AGENTS.md`、`docs/agents/`、`.git/` 或同名重复 `.zip`。

### 2. 极简确认

向用户汇报探测到的关键事实，并给出推荐默认值让用户一键确认（有冲突或特殊需求时再展开）：
- **源码子目录名**：默认 `frontend/`（避免与根目录 `AGENTS.md`、`.env`、`docs/`、`.scratch/` 冲突）。
- **本地 Git 追踪**：默认初始化 `main` 分支，将原始基线源码做成首次 commit，方便随时 `git diff` 与回滚。
- **领域文档（可选）**：按需生成根目录 `GLOSSARY.md` 与 `docs/adr/0001-frontend-workspace-layout.md`。

### 3. 标准目录落地

按以下结构搭建工作区：

```text
<workspace>/
├── .env                          # 本地私有变量（若存在，强制忽略）
├── .gitignore                    # 基于 resources/gitignore.tmpl 生成
├── AGENTS.md                     # 工作区级索引（指向 frontend/AGENTS.md，不覆盖源码自带文档）
├── GLOSSARY.md                   # （可选）基于 resources/glossary.tmpl.md 生成
├── docs/adr/                     # （可选）基于 resources/adr-layout.tmpl.md 生成
├── archives/                     # 原始基线 .zip 留底（含 .gitkeep）
├── releases/                     # 重新打包的待提交 .zip（含 .gitkeep）
├── scripts/
│   └── pack-frontend.ps1         # 复制自 scripts/pack-bundle.ps1 并按包名微调默认参数
└── frontend/                     # 从基线包解压出的干净前端源码
```

落地步骤：
1. **先写 `.gitignore`**（参考 [gitignore.tmpl](./resources/gitignore.tmpl)），确保 `.env`、`.env.*`、`*.zip`、`frontend/node_modules/`、`frontend/dist/` 在首次 `git add` 前就已被屏蔽。
2. **归档并解压基线包**：
   - 将原始 `.zip` 复制到 `archives/<原始文件名>.zip`。
   - 若仓库根目录也存在同名 `.zip`，校验 SHA-256 哈希一致后删除根目录重复副本，防止误提交。
   - 解压到 `frontend/`（若原 zip 外层自带一层冗余目录，按原包契约记录并保持一致）。
3. **复制打包脚本**：将 [pack-bundle.ps1](./scripts/pack-bundle.ps1) 复制为工作区 `scripts/pack-frontend.ps1`，根据探测结果设置默认 `BundlePrefix`（如 `site-1-frontend`）与必需契约文件列表 `RequiredRootFiles`（如 `package.json`、`frontend.manifest.json`）。
4. **更新根目录 `AGENTS.md`**：追加 `## Workspace structure` 说明，明确要求“修改前端代码前必须先阅读 `frontend/AGENTS.md`”，**严禁覆盖** `frontend/` 自带的 `AGENTS.md`。
5. **可选沉淀文档**：若用户同意，按 [glossary.tmpl.md](./resources/glossary.tmpl.md) 和 [adr-layout.tmpl.md](./resources/adr-layout.tmpl.md) 生成 `GLOSSARY.md` 与 `docs/adr/0001-frontend-workspace-layout.md`。
6. **初始化 Git 并提交基线**：执行 `git init -b main` → `git add -A` → 提交 `chore: initialize workspace with <原始包名> baseline`。

### 4. 初始化强制自检（Verification）

提交后必须运行 `git status --ignored -s` 与 `git log -n 1 --stat`，确认：
- `.env` 与 `archives/*.zip` 均显示为 `!!`（已忽略）；
- 首次 commit 中**不包含**任何 `.env`、`.zip`、`node_modules/` 或 `dist/`；
- 工作区处于 clean 状态。

---

## 阶段二：本地开发与预览约束

在修改 `frontend/` 代码期间遵守以下红线：
1. **先读子目录规范**：动手改代码前必须先阅读 `frontend/AGENTS.md`（若存在）中的业务与 UI 约束。
2. **不污染构建配置**：保持 `frontend/vite.config.*` 原样，不把本地调试地址或测试域名写死进源码；需要代理后端接口时通过环境变量临时注入。
3. **随时对照基线**：用 `git diff` 核对相对基线包的全部改动，避免误改无关文件。
4. **先查源码契约单测**：重构组件或页面前，先在 `frontend/src/**/*.test.js` 中搜索目标文件名，确认是否存在正则断言特定 class/文案/CSS 规则的源码单测（如额度标签、首页标题行数），改动时必须完整保留这些契约。（注：独立下载的客户包中 `sdk/boundary.test.js` 可能因服务端已内联 SDK 而失败，属已知基线现象。）
5. **复杂动效先在 `ui-lab/` 验证再迁移**：涉及重型 WebGL/GSAP 交互原型时，可先在工作区根目录 `ui-lab/`（位于 `frontend/` 外部，不参与打包）做零构建独立 HTML 原型确认效果，通过后再按需懒加载迁移进 `frontend/`。

---

## 阶段三：构建校验与重新打包（Verify & Pack）

当用户确认本地预览无误、准备重新打包提交时执行：

1. 在仓库根目录运行打包脚本：
   ```powershell
   .\scripts\pack-frontend.ps1 -Version v4
   ```
2. 脚本自动执行以下校验与打包动作：
   - 若缺少 `node_modules/` 自动执行 `npm ci`；
   - 强制执行 `npm run build`（构建失败立即中止打包）；
   - 以 `frontend/` 内部为根平铺写入 `releases/<BundlePrefix>-<Version>.zip`（**不套外层 `frontend/` 目录**），路径统一使用 POSIX 正斜杠 `/` 以兼容 Linux 服务端解压；
   - 强制排除 `node_modules/`、`dist/`、`.git/`、`.vite/`、`.env*`、`.DS_Store`、`Thumbs.db`、`*.log`；
   - 打包后二次读取生成的 `.zip` 做自检：确认必需契约文件位于压缩包根目录，且零命中任何禁止目录/敏感文件。
3. 向用户汇报产物路径、文件总数与压缩包大小。
