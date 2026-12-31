killport() {
  local sel
  sel=$(lsof -nP -iTCP -sTCP:LISTEN | awk 'NR>1 {print $2, $9, $1}' | sort -u | column -t |
    fzf --exact --tac --header 'PID  ADDRESS  COMMAND: pick one to kill' \
      --preview 'ps -o pid,ppid,etime,command -p {1}' --preview-window=down,30%) || return
  kill -9 "${sel%% *}"
}

killprocess() {
  local pids
  pids=$(ps aux | fzf -m --header-lines=1 | awk '{print $2}') || return
  [[ -n $pids ]] || return
  echo "Killing: ${(f)pids}"
  kill -9 ${(f)pids}
}

# Upgrade everything the dotfiles manage: mise itself, Homebrew packages, mise tools, cloned repos.
upgrade-all() {
  brew update && brew upgrade mise || return
  mise bootstrap --upgrade --only packages,tools --yes && mise bootstrap repos update
}
