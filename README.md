# dotfiles

Bare git repo, `$HOME` is the work tree.

## Setup

```sh
git clone --bare git@github.com:aous-afk/dotfiles.git $HOME/.dotfiles
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
dotfiles config remote.origin.fetch "+refs/heads/*:refs/remotes/origin/*"   # bare clones lack this
dotfiles fetch
dotfiles checkout main                  # move conflicting files away first

dotfiles submodule update --init        # nvim config
git -C ~/.config/nvim switch main
```

## Local files (untracked, optional)

| File | For |
|---|---|
| `~/.zshrc.local` | machine-specific env, PATH, aliases |
| `~/.gitconfig.local` | `user.name`, `user.email`, `user.signingkey` (needed: commits are signed) |
| `~/.tmux.local.conf` | tmux overrides |
| `~/.config/sway/monitors.conf` | `set $fm <output>` and `set $sm <output>`, first and second monitor (needed by sway) |

## Configured

- **zsh**: oh-my-zsh, vi mode, zoxide, nvm; `misc/exports`, `misc/aliases`, `misc/functions`, `misc/theme` (prompt and cyberdream colors)
- **git**: delta (cyberdream theme), nvim as diff/merge tool, rebase on pull, SSH signing
- **tmux**: prefix `C-a`, vim-tmux-navigator, resurrect + continuum, tmux-menus; look in `~/.tmux.style.conf` (catppuccin + cyberdream)
- **nvim**: submodule → [nvimConfig](https://github.com/aous-afk/nvimConfig)
- **broot**: modal mode, cyberdream skin, bat preview; keys in [its README](.config/broot/README.md)
- **bat**: cyberdream theme
- **lazygit, alacritty, sway, waybar, rofi, taskwarrior**

## Shortcuts

### Shell (fzf)

| Key | Action |
|---|---|
| `ctrl-r` | Search command history |
| `ctrl-t` | Find a file, insert its path |
| `alt-c` | Find a folder, go there |
| `**` + `tab` | Complete with a list: `nvim **`, `kill **`, `ssh **` |

In the list: `ctrl-j`/`ctrl-k` move, `tab` marks several, `enter` chooses, `esc` cancels.
Search: `'abc` exact, `^abc` starts with, `abc$` ends with, `!abc` without.

### tmux (prefix `ctrl-a`)

| Key | Action |
|---|---|
| `ctrl-h/j/k/l` | Move between panes and nvim splits (no prefix) |
| prefix `\|` / `-` | Split side by side / top and bottom |
| prefix `h/j/k/l` | Resize pane |
| prefix `m` | Zoom pane |
| prefix `\` | Menu of tmux actions |
| prefix `ctrl-s` / `ctrl-r` | Save / restore sessions |
| prefix `ctrl-l` | Clear screen |
| prefix `r` | Reload config |
| prefix `I` | Install plugins |

### sway (`alt`)

| Key | Action |
|---|---|
| `alt-enter` | Terminal |
| `alt-d` / `alt-tab` | Start an app / switch window |
| `alt-h/j/k/l` | Focus window, with `shift` move it |
| `alt-f` | Fullscreen |
| `alt-s` / `alt-w` / `alt-e` | Stacked / tabs / split layout |
| `alt-shift-space` | Float window |
| `alt-r` | Resize mode, `esc` leaves |
| `alt-shift-q` | Close window |
| `alt-shift-c` | Reload config |

### broot

See [its README](.config/broot/README.md).

## Needed

```sh
sudo pacman -S zsh git git-delta neovim tree-sitter-cli tmux lazygit fzf eza zoxide broot jless bat python
```

- oh-my-zsh + custom plugins: zsh-autosuggestions, zsh-syntax-highlighting, zsh-vi-mode
- tpm: `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`, then `prefix + I`
- catppuccin tmux (manual install, not via tpm) + [cyberdream](https://github.com/scottmckendry/cyberdream.nvim) theme:
  ```sh
  git clone -b v2.3.2 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
  cp cyberdream.conf ~/.config/tmux/plugins/catppuccin/tmux/themes/catppuccin_cyberdream_tmux.conf
  ```
  `cyberdream.conf` is from cyberdream.nvim's `extras/tmux/`.
- nvm + node, CommitMono Nerd Font
- nvim: `:Lazy sync` on first start
- bat: `bat cache --build`, or bat and delta can't find the cyberdream theme
- broot: `broot --install` creates the `br` launcher that `.zshrc` loads (not tracked)

## Notes

- Never `dotfiles stash -u` / `dotfiles add -A` (work tree is all of `$HOME`).
- To track a new file, whitelist it **and its parent dir** in `.gitignore`.
- tmux theme changes before catppuccin's `run` line (flavor, window style, icons) need `tmux kill-server`; a config reload ignores them (catppuccin uses `set -o`). Changes to `~/.tmux.local.conf` can't override them.
