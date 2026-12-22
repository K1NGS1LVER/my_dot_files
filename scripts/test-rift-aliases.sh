#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

zsh -f -c '
  source "$1"
  whence -v rift-start >/dev/null
  whence -v rift-stop >/dev/null
  [[ "$(alias rift-start)" == *"rift service start"* ]]
  [[ "$(alias rift-stop)" == *"rift service stop"* ]]
' zsh "$root/shell/shared/aliases.zsh"

nu --no-config-file -c "
  source \"$root/shell/shared/aliases.nu\"
  let cmds = (scope commands | get name)
  if not ((\"rift-start\" in \$cmds) and (\"rift-stop\" in \$cmds)) {
    exit 1
  }
"

grep -A1 'def rift-start \[\]' "$root/shell/shared/aliases.nu" | grep -q 'rift service start' || exit 1
grep -A1 'def rift-stop \[\]' "$root/shell/shared/aliases.nu" | grep -q 'rift service stop' || exit 1

echo "rift aliases: zsh + nu OK"
