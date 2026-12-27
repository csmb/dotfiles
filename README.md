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

## tmux and Claude Code

`tmux.conf` puts each session's folder in the status bar, along with two things from
Claude Code: which other sessions need you, and how full this conversation is. The tmux
key is `Ctrl-k` instead of `Ctrl-b`, and `Ctrl-k s` lists the sessions.

Needs `jq`, and is tested on tmux 3.8a. `welcome.sh` doesn't set this up. From this folder:

```
mkdir -p ~/.claude/hooks
ln -s "$PWD/tmux.conf" ~/.tmux.conf
ln -s "$PWD/claude/tmux-needs-you.sh" "$PWD/claude/tmux-context.sh" ~/.claude/hooks/
```

`ln` stops if a file is already there, so move the old one away first.

Then copy the contents of `claude/settings-tmux.json` into `~/.claude/settings.json`. If
that file already has hooks for the same event, add these to its list instead of
replacing it.

If tmux is already running, load the new config with `tmux source-file ~/.tmux.conf`.
