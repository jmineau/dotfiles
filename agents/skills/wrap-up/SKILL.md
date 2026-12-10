---
name: wrap-up
description: End a session in a repo that has James's dev/ folder after something changed - rewrite dev/status.md to the present, record rules and decisions, commit dev/, and end the report with what was written where. Use before stopping, or when asked to "wrap up", "hand off" or "save state".
---

# Wrap up a session

Rules: the global `AGENTS.md`, "The `dev/` folder". No `dev/`: offer
`init-dev`.

1. **Rewrite `dev/status.md`** to describe the present, not a diary. Take out
   what is done (a merged PR, a released version, an answered question).
   Under 100 lines; move long evidence to `dev/notes/` and point at it.
   Your "Working now" line: remove it when the work is done or has become a
   PR. Stopped part-way: rewrite it so the next session can pick the work up
   (what it is; where it is: files, branch, uncommitted or not pushed; since
   when; the next step). Set `Updated:` to today and what this session did.
2. **Check what you name.** A PR or issue: ask GitHub for its state, do not
   copy the old line. A path, function or job: check it still exists.
3. **"Waiting on James"** holds only decisions that still need him and steps
   only he can do, never a PR. One or two lines each: what he does, what it
   is, what you checked.
4. **Record rules and decisions where they belong**: a rule he gave in
   `dev/conventions.md`, in his words with the date and the reason (one that
   holds in every project: the global `AGENTS.md`); a decision in
   `dev/decisions.md` with its flip count; a fact any contributor could use
   in the repo's `AGENTS.md`, through a PR.
5. **Close finished plans**: what a plan settled goes into `decisions.md`,
   the plan to `dev/archive/plans/`.
6. **Commit `dev/`**: `git -C <main checkout>/dev add -A` and `commit -m
   "<what changed>"`. Use the main checkout's full path from a worktree. No AI
   attribution.
7. **End the report** with what you wrote down and where, any wrong line you
   fixed or removed, and uncommitted changes in the outer repo.
