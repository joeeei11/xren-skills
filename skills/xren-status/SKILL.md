---
name: xren-status
description: Create and maintain PROJECT-STATUS.md, a concise plain-Chinese dashboard for the project owner. Use when setting up a project dashboard, reporting progress, or when a user-visible task starts, completes, blocks, or changes scope. It summarizes existing evidence and does not replace specifications, tickets, ADRs, or tests.
---

# Xren-status

Give the project owner one reliable, non-technical view of progress. This is a
dashboard, not a second source of truth.

## Source Of Truth

Before creating or updating the dashboard, inspect the project instructions and
the artifacts that already define the work: requirements or specs, active task
records, accepted ADRs, recent commits, and current test or review evidence.

- The dashboard must never introduce a requirement, task, decision, completion
  claim, or progress count that is absent from those artifacts.
- When evidence conflicts, preserve the established technical source and correct
  the dashboard. Do not resolve the conflict by editing requirements or ADRs.
- State `待验证` when a claimed result lacks fresh verification evidence.

## First Use In A Project

1. Read the repository's `AGENTS.md` or equivalent project instructions.
2. If `PROJECT-STATUS.md` does not exist, create it at the repository root using
   the template below. If a comparable owner-facing dashboard already exists,
   improve that file instead of adding a duplicate.
3. Add this compact section to `AGENTS.md` when no equivalent rule exists. Keep
   all existing project instructions unchanged.

   ```md
   ## 项目驾驶舱
   开始项目工作前阅读 `PROJECT-STATUS.md`。当用户可见任务开始、验证完成、出现需要所有者决策的阻塞，或产品范围改变时，使用 `xren-status` 更新它。状态页只写普通中文和用户可观察的结果；需求、任务、ADR、测试仍是权威依据。
   ```

4. Tell the owner the file path and summarize the current task, next task, and
   any decision needed in no more than three short lines.

## Update Triggers

Update the dashboard only when one of these events occurs:

1. A user-visible task becomes active or changes its deliverable.
2. A task is independently verified or merged, or becomes blocked.
3. The product goal, phase, scope, or acceptance behavior changes.
4. The owner explicitly asks for project progress.

Do not update it for ordinary commits, internal refactors, test retries, or
conversation summaries. The dashboard should remain short and useful.

## Writing Rules

- Write in plain Chinese for a non-technical owner. Explain what a user can do,
  not files, modules, APIs, commands, or implementation methods.
- Keep `当前只做这一件事` to one outcome. If multiple technical tasks run in
  parallel, name their shared user-facing outcome.
- Keep `需要我决定` to actual owner decisions. Write `无` when nothing is blocked.
- Use completed and total counts only when the approved task list defines the
  same user-visible units. Never estimate a percentage.
- Keep the file under 40 lines. Replace stale content instead of adding a log.

## Dashboard Template

```md
# 项目状态

## 最终目标
<项目完成后，用户能做什么>

## 当前可用
- <已经验证、用户可以实际使用的结果>

## 当前只做这一件事
<当前用户可见结果>
完成标准：<用户如何判断完成>

## 下一步
<下一个用户可见结果>

## 需要我决定
无

## 进度
阶段：<当前阶段> / <总阶段数或“尚未拆分”>
用户功能：<已完成> / <总数或“尚未拆分”>
最后验证：<日期；普通中文结论，或“待验证”>
```

## Work With The Engineering Skills

- `setup-matt-pocock-skills`: establish the project tracker and domain-doc
  layout first; then initialize this dashboard.
- `grill-with-docs`: reflect an approved goal, scope, or phase change here.
- `to-tickets`: derive the current item, next item, and valid counts from its
  approved user-visible ticket slices; do not copy ticket details.
- `implement` and `tdd`: provide implementation and test evidence, but do not
  mark a feature usable before the applicable review or verification evidence.
- `code-review`: when its outcome changes the project state, record either the
  verified user result or the owner's required decision.

After each dashboard update, report only: `当前：...；下一步：...；需要决定：...`.
