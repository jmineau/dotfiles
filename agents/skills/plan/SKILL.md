---
name: plan
description: Start or update a numbered plan in dev/plans/ from PLAN_TEMPLATE.md, for work that needs James's agreement first or spans several sessions. Use when work is bigger than one PR, or when James asks for a plan.
---

# Make a plan in `dev/plans/`

1. Small work (a bug fix, one PR) needs no plan: an issue and a PR are enough.
2. Copy `PLAN_TEMPLATE.md` (beside this file) to
   `<root>/dev/plans/NNN__<project>__short_slug.md`, where NNN is the next
   number across `dev/plans/` and `dev/archive/plans/` (`ls` both).
3. Fill "For James" first: what changes for a user, with an example, and the
   decisions he must make, each with your recommendation first. The plan is
   `decided` only when he says so.
4. The plan holds what GitHub cannot: local paths, private evidence, long
   analysis, the log. Track the work itself on GitHub (issue, PR), with no
   local paths and no plan numbers. Keep the "Work" checkboxes and the "Log"
   current: the next session starts from them.
5. When the work is done, move what it settled into `dev/decisions.md`, add a
   closing log line, and move the plan to `dev/archive/plans/`.
6. Commit `dev/` (skill `wrap-up`).
