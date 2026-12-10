# Prompt and completion. Source from ~/.bashrc, in interactive shells.
# [Name@host:dir]> in blue, cyan and red. Set PROMPT_NAME before sourcing
# to show something other than your user name.
PS1='\[\e[00m\][\[\e[1;34m\]'"${PROMPT_NAME:-\\u}"'@\h\[\e[00m\]:\[\e[1;36m\]\W\[\e[00m\]]\[\e[1;31m\]> \[\e[00m\]'

# Tab lists the completions when there is more than one.
bind "TAB:complete"
bind "set show-all-if-ambiguous on"
# Expand variable names in paths on tab.
shopt -s direxpand
