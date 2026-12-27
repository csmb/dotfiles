#!/bin/bash
# Links the zsh, tmux and Claude Code files in this folder into your home folder, so
# there's one copy of each. Safe to run again. A different file that's already there is
# kept beside the link as <name>.before-dotfiles.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

keep() {  # move $1 aside without overwriting an earlier one
  local old="$1.before-dotfiles"
  [ -e "$old" ] && old="$old.$(date +%Y%m%d%H%M%S)"
  mv "$1" "$old" && echo "Kept your old $1 as $old"
}

link() {
  local from="$here/$1" to="$2"
  [ "$(readlink "$to" || true)" = "$from" ] && return
  mkdir -p "$(dirname "$to")"
  if [ -L "$to" ] || cmp -s "$from" "$to"; then rm -f "$to"; elif [ -e "$to" ]; then keep "$to"; fi
  ln -s "$from" "$to"
  echo "Linked $to"
}

link zprofile ~/.zprofile
link tmux.conf ~/.tmux.conf
link claude/tmux-needs-you.sh ~/.claude/hooks/tmux-needs-you.sh
link claude/tmux-context.sh ~/.claude/hooks/tmux-context.sh

# Claude Code's settings hold more than this, so add to that file instead of linking it.
settings=~/.claude/settings.json
[ -s "$settings" ] || echo '{}' > "$settings"
if ! grep -q 'tmux-needs-you.sh' "$settings"; then
  new="$(jq -s '.[0] as $mine | .[1] as $add | $mine
    | .hooks = reduce ($add.hooks | to_entries[]) as $e ($mine.hooks // {}; .[$e.key] += $e.value)
    | .statusLine = ($mine.statusLine // $add.statusLine)' "$settings" "$here/claude/settings-tmux.json")"
  cp "$settings" "$settings.before-dotfiles"
  printf '%s\n' "$new" > "$settings"
  echo "Added the tmux hooks to $settings"
fi
