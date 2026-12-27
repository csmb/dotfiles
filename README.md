## Getting Started

To get these up and running, perform the following:

```
git clone https://github.com/csmb/dotfiles.git
cd dotfiles
bash welcome.sh
```

Running `bash welcome.sh` will complete the following:

- Install the Homebrew Packages in `homebrew_install.sh`
- Install the one time setup script in `preferences.sh`
- Remove a dotfile, then symlink the new one from the repo

## zsh, tmux and Claude Code

What I use now. `welcome.sh` above is the old bash setup and doesn't include it.

```
bash link.sh
```

That links these into your home folder, keeping any file it replaces:

- `zprofile`: the prompt and git shortcuts. Keep passwords and tokens out of it, because
  this repo is public. `~/.zshrc` isn't in here, so they can go there.
- `tmux.conf`: the status bar shows each session's folder, which other sessions need you,
  and how full this Claude Code conversation is. The tmux key is `Ctrl-k` instead of
  `Ctrl-b`, and `Ctrl-k s` lists the sessions.
- `claude/`: the scripts behind those last two. `link.sh` adds the settings they need
  (`claude/settings-tmux.json`) to your `~/.claude/settings.json`.

Needs `jq`, and is tested on tmux 3.8a. If tmux is already running, load the config with
`tmux source-file ~/.tmux.conf`.
