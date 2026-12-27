autoload -Uz vcs_info
precmd() { vcs_info }

autoload -U colors && colors

# Git branch format
zstyle ':vcs_info:git:*' formats '%F{green}∆ %b%f'

set_prompt() {
  local git_branch=""
  [[ -n ${vcs_info_msg_0_} ]] && git_branch=" ${vcs_info_msg_0_}"

battery_pct() {
  pmset -g batt | grep -o '[0-9]\+%';
}

  PROMPT="%F{yellow}%*%f %F{green}%m${git_branch} %F{magenta}%~%f "
}

precmd_functions+=(set_prompt)

export LANG=en_US.UTF-8

eval "$(/opt/homebrew/bin/brew shellenv)"

alias gs="git status"
alias gl="git log --oneline --graph --decorate"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gco="git checkout"
alias gb="git branch"
