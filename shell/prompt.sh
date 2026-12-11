# Prompt and completion. Source from ~/.bashrc, in interactive shells.
#
# With Starship (https://starship.rs) installed, it draws the prompt from
# starship/starship.toml in this repo, the same on every machine. Without it,
# the prompt is [Name@host:dir]> in blue, cyan and red; set PROMPT_NAME before
# sourcing to show something other than your user name.
# Found on PATH, or in ~/.local/bin when that is added to PATH later in login.
_starship=$(command -v starship || true)
[ -z "$_starship" ] && [ -x "$HOME/.local/bin/starship" ] && _starship="$HOME/.local/bin/starship"
if [ -n "$_starship" ]; then
    export STARSHIP_CONFIG="${BASH_SOURCE[0]%/shell/prompt.sh}/starship/starship.toml"
    eval "$("$_starship" init bash)"
else
    PS1='\[\e[00m\][\[\e[1;34m\]'"${PROMPT_NAME:-\\u}"'@\h\[\e[00m\]:\[\e[1;36m\]\W\[\e[00m\]]\[\e[1;31m\]> \[\e[00m\]'
fi

unset _starship

# Tab lists the completions when there is more than one.
bind "TAB:complete"
bind "set show-all-if-ambiguous on"
# Expand variable names in paths on tab.
shopt -s direxpand
