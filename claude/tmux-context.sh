#!/bin/sh
# Saves how full this conversation is, for "context: 62%" in the tmux status bar.
# 100% is the point where Claude Code summarizes the conversation.
# Claude Code runs it as its status line (statusLine in ~/.claude/settings.json),
# and when a session ends, where there is no number, so the old one is cleared.
# Prints nothing, but Claude Code still keeps one blank line for it under the prompt.
# No-op outside tmux.
[ -n "$TMUX_PANE" ] || exit 0
pct=$(jq -r '.context_window.used_percentage // 0 | floor' 2>/dev/null)
if [ "${pct:-0}" -gt 0 ] 2>/dev/null; then
  tmux set-option -p -t "$TMUX_PANE" @context "$pct%"
else
  tmux set-option -p -u -t "$TMUX_PANE" @context
fi >/dev/null 2>&1
exit 0
