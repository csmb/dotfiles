#!/bin/sh
# Flags this tmux session as waiting for you ("needs you: 0 4" in every other
# session's status bar). Claude Code runs it from the hooks in ~/.claude/settings.json;
# the display and the clear-when-you-look rules are in ~/.tmux.conf.
# Prints nothing and never fails, so it can't disturb Claude. No-op outside tmux.
[ -n "$TMUX_PANE" ] || exit 0
case "$1" in
  on)  tmux set-option -t "$TMUX_PANE" @needs_you 1 ;;
  off) tmux set-option -u -t "$TMUX_PANE" @needs_you ;;
esac >/dev/null 2>&1
exit 0
