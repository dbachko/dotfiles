alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias -- -="cd -"
for i in {1..9}; do alias $i="cd -$i"; done; unset i
alias d='dirs -v'
alias dotfiles='cd $DOTFILES'

alias mv='mv -v'
alias cp='cp -v'
alias rm='rm -v'
alias rd=rmdir
alias _='sudo '
alias g=git
alias v=vim
alias history='fc -l 1'
alias grep='grep --color=auto --exclude-dir={.git,.hg,.svn,.idea,.venv,venv,node_modules}'
alias egrep='grep -E'
alias fgrep='grep -F'
alias diff='diff --color=auto'

if (( $+commands[eza] )); then
  alias ls='eza --group-directories-first --icons=auto --hyperlink=auto -A'
  alias la='eza --group-directories-first --icons=auto --hyperlink=auto -al --git'
fi
alias l='ls -lah'
alias ll='ls -lh'
(( $+commands[bat] )) && alias cat='bat -P'
(( $+commands[bat] )) && alias -g -- --help='--help 2>&1 | bat --language=help --style=plain'

alias gr='cd "$(git rev-parse --show-toplevel)"'
alias rgu='rg -uu'
alias sorteduniq='sort | uniq -c | sort -rn'

# Shared SSH connections (ControlMaster): check one, or close it when it has gone stale.
alias ssh-check='ssh -O check'
alias ssh-exit='ssh -O exit'

if (( $+commands[jj] )); then
  alias jd='jj desc' jf='jj git fetch' jn='jj new' jp='jj git push' js='jj st'
fi

unalias md 2>/dev/null
md() { mkdir -p "$1" && cd "$1"; }
take() { md "$@"; }
mkcd() { md "$@"; }
cdf() { cd "$(osascript -e 'tell app "Finder" to POSIX path of (insertion location as alias)')"; }
