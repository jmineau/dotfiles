# Aliases that make sense on any machine. Source from ~/.bashrc.
alias home="cd ~"
alias ll="ls -alF"
alias ipy="ipython"
command -v radian > /dev/null && alias r="radian"
# Every branch as a one-line graph (also `git history`, from git/gitconfig).
alias githistory="git log --oneline --decorate --graph --all"
