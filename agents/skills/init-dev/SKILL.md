---
name: init-dev
description: Create James's local dev/ folder in a repo (README, goals, roadmap, status, conventions, decisions, local-setup, plans/, archive/) with its own git repo, plus the CLAUDE.local.md that loads it. Use when asked to "init dev", "set up the dev folder", or to give a repo that has no dev/ the same notes his packages have.
---

# init-dev

The layout and the rules for writing in it are in the global `AGENTS.md`,
"The `dev/` folder". Never overwrite: create only what is missing and say
which files you added.

1. Find the repo root: `git rev-parse --show-toplevel`. Not a git repo: say so
   and stop. In a worktree, stop and name the main checkout: `dev/` lives
   there only.
2. Add `/dev/` and `CLAUDE.local.md` to `.git/info/exclude` if they are not
   already ignored (`git check-ignore -q dev` and `git check-ignore -q
   CLAUDE.local.md`, one path a call: `-q` refuses two). Never touch
   `.gitignore`. If `dev/` is tracked by the repo, leave it and tell James.
3. Create the files. Fill them from what the repo shows (README, `git log`,
   config, open PRs); leave a section empty rather than guess.

| File | Starting content |
|---|---|
| `dev/README.md` | What this folder is, that it is its own git repo and the commit command with the full path, a "Start here" table (James: `goals.md`, `roadmap.md`, "Waiting on James"; an agent: `status.md`, `conventions.md`, the task's plan), and what is here besides the standard files |
| `dev/goals.md` | Title and "James's goals. Agents read this file and never edit it." Then nothing: he writes it |
| `dev/roadmap.md` | "What comes first, and why." Only priorities he has stated |
| `dev/status.md` | An `Updated: YYYY-MM-DD (what this session did)` line, then `## Working now`, `## Open PRs`, `## Waiting on James` |
| `dev/conventions.md` | "James's rules for this project only, each with his words and the reason." Then "None yet." |
| `dev/decisions.md` | "What James has settled, so no agent proposes again what was decided against. A reversed decision says so on its line and counts the flips." |
| `dev/local-setup.md` | The environment and test commands that work on this machine, as you verified them. Nothing to verify (no interpreter, no tests): say so and why, don't guess |
| `dev/plans/`, `dev/archive/plans/` | Empty |
| `dev/.gitignore` | `__pycache__/`, `*.pyc`, `.ipynb_checkpoints/` |

4. Write `CLAUDE.local.md` at the repo root if there is none:

   ```
   @AGENTS.md
   @dev/conventions.md
   @dev/status.md

   # Local notes (never committed)

   James's notes for agents are in `dev/` (`dev/README.md` is the map). Before
   a design change read `dev/decisions.md`; before heavy jobs or tests,
   `dev/local-setup.md`. End a session that changed something with the
   `wrap-up` skill.
   ```

   Leave out the `@AGENTS.md` line when the repo has no `AGENTS.md`.
5. Make `dev/` its own repo and commit: `git -C <root>/dev init -q`, then
   `add -A` and `commit -m "Start dev/"`. Never give it a public remote.
6. Back up its history, if James's private guide says where `dev/` histories
   are backed up on this machine. Do what it says for this machine:
   - **A bare repo** (a path or an SSH address): create it there with
     `git init -q --bare <path>/<repo>-dev.git`, then in `dev/` run
     `git remote add backup <address>` and `git push -q -u backup --all`. Copy
     `post-commit` from this skill's folder to `dev/.git/hooks/post-commit`
     and make it executable, so every later commit is pushed. Check that
     `git ls-remote backup` lists `dev/`'s HEAD commit.
   - **A list of repos that a job packs up**: add this `dev/` to the list.

   If the guide names no place for this machine, set nothing up and say in
   the report that this `dev/` has no backup.
7. Report what you created in two or three lines, where the backup is (or
   that there is none), and that `goals.md` and `roadmap.md` wait for James.
