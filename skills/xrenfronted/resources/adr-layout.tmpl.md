---
status: accepted
---

# 前端源码独立存放于 `frontend/` 子目录并通过根目录脚本打包

本仓库采用 `frontend/` 子目录隔离前端源码，并在工作区根目录分别设立 `archives/`（原始基线包）、`releases/`（待提交源码资源包）和 `scripts/`（打包校验脚本），而不是将前端源码直接解压平铺在仓库根目录。

## Considered Options

- **根目录平铺**：直接解压到仓库根目录，打包时通过排除列表过滤 `.env`、`docs/`、`.scratch/` 等非前端文件。缺点是容易与工作区根目录的 `AGENTS.md` 冲突，且存在将 `.env`（含私有凭证）或工作区文档误打入提交包的风险。
- **`frontend/` 子目录隔离（已采纳）**：前端源码与其自带的 `frontend/AGENTS.md` 原样保留在 `frontend/` 内；工作区级规则、工单、ADR、归档包与发布包留在外层。

## Consequences

- 统一使用工作区根目录的 `scripts/pack-frontend.ps1` 重新打包：打包前先执行 `npm run build` 校验，再将 `frontend/` 内容**平铺至压缩包根目录**（不套外层 `frontend/` 文件夹），并强制排除 `node_modules/`、`dist/`、`.git/`、`.env*` 与日志文件。
- 本地预览在 `frontend/` 下运行 `npm run dev`，保持构建配置原样不写死本地代理地址；如需联调指定后端，仅通过环境变量临时注入。
- 本地使用 Git 追踪 `frontend/` 与工作区文档改动，`.env`、`node_modules/`、`dist/` 及所有 `*.zip` 一律由 `.gitignore` 排除。
