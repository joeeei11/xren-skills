# 前端工作区术语表

本工作区用于对前端源码资源包进行本地二次开发、预览验证，并按原始契约重新打包提交。

## Language

**源码资源包（Source Bundle）**：
上传到目标平台或站点后台的标准 `.zip` 压缩包，根目录直接包含 `package.json`、`src/`、`public/` 及契约清单文件，不含 `node_modules/`、`dist/` 或任何工作区私有文件。
_Avoid_：源码包、前端包、部署包、产物包

**构建产物（Build Output）**：
在 `frontend/` 下运行 `npm run build` 生成的 `dist/` 静态文件，本地仅用于打包前构建校验，不作为直接提交物。
_Avoid_：dist 包、发布包、上线文件

**基线归档包（Baseline Archive）**：
存放在 `archives/` 下的上游原始只读压缩包，用于对照与兜底留存，永不原地修改。
_Avoid_：旧包、备份包
