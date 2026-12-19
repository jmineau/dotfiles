#!/bin/bash
# Link this repo into $HOME (Linux / macOS). Safe to re-run.
# Never overwrites: anything that already exists is reported and left alone.
#
#   bash install.sh [machine]
#
# `machine` names this computer (m-pi, chpc, ...). It is remembered in
# ~/.config/dotfiles/machine, so later runs don't need it. With a machine
# name and a private overlay repo (default ~/.m-dots, or $DOTFILES_PRIVATE),
# that repo's skills and its machines/<machine>/agents/ folder are linked as well.
repo="$(cd "$(dirname "$0")" && pwd)"
private="${DOTFILES_PRIVATE:-$HOME/.m-dots}"

saved="$HOME/.config/dotfiles/machine"
machine="${1:-$(cat "$saved" 2>/dev/null)}"
if [ -n "$1" ]; then
    mkdir -p "$(dirname "$saved")" && echo "$1" > "$saved"
fi
echo "repo: $repo   private: $([ -d "$private" ] && echo "$private" || echo none)   machine: ${machine:-none}"

link() {  # link <source> <target>
    if [ -L "$2" ] && [ "$(readlink "$2")" = "$1" ]; then return; fi
    if [ -e "$2" ] || [ -L "$2" ]; then
        echo "SKIP  $2 already exists (left alone)"
        return
    fi
    mkdir -p "$(dirname "$2")"
    ln -s "$1" "$2" && echo "LINK  $2 -> $1"
}

# Skills: one link per skill. The first folder that has a skill wins, so a
# machine's own version of a skill replaces the shared one.
skill_dirs=("$private/agents/skills" "$repo/agents/skills")
[ -n "$machine" ] && skill_dirs=("$private/machines/$machine/agents/skills" "${skill_dirs[@]}")
for dir in "${skill_dirs[@]}"; do
    for skill in "$dir"/*/; do
        [ -d "$skill" ] || continue
        name="$(basename "$skill")"
        [ -e "$HOME/.claude/skills/$name" ] || link "${skill%/}" "$HOME/.claude/skills/$name"
        # Codex reads skills from its own folder, when it is installed.
        if [ -d "$HOME/.codex" ] && [ ! -e "$HOME/.codex/skills/$name" ]; then
            link "${skill%/}" "$HOME/.codex/skills/$name"
        fi
    done
done

# This machine's guide for agents: ~/AGENTS.md, when the overlay has one.
guide="$private/machines/$machine/agents/AGENTS.md"
[ -n "$machine" ] && [ -f "$guide" ] && link "$guide" "$HOME/AGENTS.md"

# Settings for the greeting (BIRTHDATE, MODE), when the overlay has them.
[ -f "$private/custom.config" ] && link "$private/custom.config" "$HOME/.custom.config"

# Claude's global instructions: a file of imports, nothing else. The guides
# themselves are AGENTS.md files any agent can read.
stub="$HOME/.claude/CLAUDE.md"
imports="@$repo/agents/AGENTS.md"
[ -f "$private/agents/AGENTS.md" ] && imports="$imports
@$private/agents/AGENTS.md"
[ -e "$HOME/AGENTS.md" ] && imports="$imports
@$HOME/AGENTS.md"
if [ ! -e "$stub" ]; then
    mkdir -p "$(dirname "$stub")"
    echo "$imports" > "$stub"
    echo "WROTE $stub"
else
    echo "$imports" | while read -r line; do
        grep -qF "$line" "$stub" || echo "TODO  add this line to $stub:  $line"
    done
fi
