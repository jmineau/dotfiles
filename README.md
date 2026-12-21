# dotfiles

The part of my setup I use on every machine: a Windows laptop, a Raspberry Pi
home server, a Linux laptop and a university HPC account. It holds
instructions and skills for coding agents, shared git and shell settings, and
a few small scripts.

It is one half of a pair. A private overlay repo with the same folders holds
what is personal or tied to one machine (host names, ssh config, each
machine's own guide). This repo works on its own without it.

## Layers

Agents read these in order; later ones override earlier ones.

1. `agents/AGENTS.md` here: who I am and how I like to work.
2. `~/AGENTS.md`: the machine's own guide, if it has one (paths, schedulers,
   quotas). It comes from the overlay repo.
3. The project's own `AGENTS.md` / `README.md`.

Guides are written as `AGENTS.md`, for any agent. A tool's own file
(`~/.claude/CLAUDE.md`, a repo's `CLAUDE.local.md`) only imports them and
is not kept in git.

## Contents

| Path | What it is |
|---|---|
| `agents/AGENTS.md` | Portable agent instructions, including the `dev/` convention |
| `agents/skills/init-dev/` | `/init-dev`: create a repo's local `dev/` folder and its `CLAUDE.local.md`, and back up its history where the private guide names a place (`post-commit` is the hook it installs) |
| `agents/skills/plan/` | `/plan`: start a numbered plan in `dev/plans/` from the template beside it |
| `agents/skills/wrap-up/` | `/wrap-up`: rewrite `dev/status.md`, record decisions, commit `dev/` |
| `agents/skills/improve-docs/` | `/improve-docs`: fix, cut and tighten a repo's documentation; docs only |
| `git/gitconfig` | Shared git settings; each machine's `~/.gitconfig` includes it. Adds `git history` and `git gone` |
| `git/ignore` | Files ignored in every repo (set as `core.excludesFile` by the shared config) |
| `shell/aliases.sh`, `env.sh`, `prompt.sh` | Bash pieces to source from `~/.bashrc`. `prompt.sh` uses Starship when it is installed; `env.sh` also loads the two below |
| `shell/days_alive.sh`, `powershell/days_alive.ps1` | Set `DAYS_ALIVE`, the day of your life it is, for the greeting. Read `BIRTHDATE` from `~/.custom.config` (template: `custom.config.example`) |
| `shell/greeting.sh`, `powershell/greeting.ps1` | Greeting when a terminal opens: the day of your life and a quote from `assets/greeting_quotes/` (`MODE` in `~/.custom.config` picks the set) |
| `assets/greeting_quotes/` | Quotes for the greeting, one per line; one file per `MODE` |
| `starship/starship.toml` | One [Starship](https://starship.rs) prompt for bash and PowerShell: host, folder, git branch and status, active environment, slow-command time |
| `powershell/profile.ps1` | PowerShell pieces to dot-source from `$PROFILE` |
| `shell/python.sh` | Opt-in: pip only installs inside a virtual environment (not for conda or pixi users) |
| `r/Rprofile`, `r/lintr` | R: CRAN mirror, lintr defaults |
| `agents/claude/settings.json` | Claude Code settings to start a machine from: copy to `~/.claude/settings.json`. Each session start pulls both dotfiles repos; commits and PRs carry no AI attribution |
| `bin/make_group_writable` | Add group write permission to a folder tree |
| `bin/git-gone` | `git gone`: delete local branches whose remote is gone, after asking |
| `machines/chpc/slurm-aliases.sh` | `si`, `si2`, `sq`: readable SLURM listings |

## Install

Clone to `~/.dotfiles`, then run the installer with a name for the machine.
Both installers are safe to re-run and never overwrite an existing file.

Linux / macOS:

    bash install.sh m-pi

Windows (PowerShell):

    .\install.ps1 m-pad

What they do:

- Link each skill into `~/.claude/skills/` (and `~/.codex/skills/` on Linux,
  when Codex is installed). With the overlay repo at `~/.m-dots`, its skills
  are linked too, and a machine's own version of a skill wins.
- Create `~/.claude/CLAUDE.md` as a file of imports: `agents/AGENTS.md`, the
  overlay repo's `agents/AGENTS.md` when it has one, and the machine's guide. If that file already exists, they print the lines to
  add by hand.
- Linux only: link the overlay's `machines/<machine>/agents/AGENTS.md` to
  `~/AGENTS.md`, and its `custom.config` to `~/.custom.config` (the greeting's
  settings, from `custom.config.example`). Windows cannot link a single file
  without admin rights, so the PowerShell scripts read
  `~\.m-dots\custom.config` when `~\.custom.config` is missing.

Because everything is linked, `git pull` is the whole update step.

Not linked for you, since every machine already has its own: add
`[include] path = ~/.dotfiles/git/gitconfig` to `~/.gitconfig`, and source
the `shell/*.sh` files you want from `~/.bashrc`.

## What belongs here

A file moves here when a second machine needs it and it is fit to share.
Paths, module loads and anything else tied to one machine go in the overlay
repo's `machines/<name>/`. Never commit secrets: `~/.api_keys.env` and keys
stay out of git. Your own `custom.config` (it holds a birth date) goes in the
private overlay repo, not here.
