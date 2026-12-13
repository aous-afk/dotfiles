# broot

Verbs and shortcuts set in `verbs.hjson`. Broot's built-in verbs (`:cp`, `:mv`, `:rm`, `:mkdir`, ...) also work; press `?` in broot for the full list.

Restart broot after changing any config file.

## Modes

Modal mode is on (`modal: true` in `conf.hjson`), and broot starts in command mode.

- **Command mode:** single letters are shortcuts.
- **Input mode:** type a search or a verb. Enter it with `/`, `:` or `space`; leave it with `esc`.

To turn it off, comment out `modal` and `initial_mode`. See https://dystroy.org/broot/vim_mode/.

## Open and edit

| Key | Verb | Action |
|---|---|---|
| `enter`, `ctrl-e` | `:edit`, `:e` | Open the text file in `$EDITOR`; `enter` on a folder still opens the folder |
| `alt-v` | `:view` | Open the file in `bat`, paged |
| `O`, `ctrl-alt-o` | `:json` | Open the `.json` file in `jless` |
| | `:create {subpath}` | Open a new file in `$EDITOR`, relative to the selected directory |
| `ctrl-t` | `:terminal` | Open a shell in the current directory; exit to return to broot |

## Files and git

| Key | Verb | Action |
|---|---|---|
| `F8` | | Move the selection to the trash, without asking |
| `ctrl-b` | `:backup {version}` | Copy to `name-version.ext`; type the version, then press enter |
| | `:git_diff`, `:gd` | Run `git difftool` on the file |
| `alt-g` | | Toggle the git status filter |

The built-in `:rm` deletes permanently. Only `F8` uses the trash.

## Move around

In command mode:

| Key | Action |
|---|---|
| `j` / `k` | Line down / up |
| `h` / `l` | Parent folder / enter folder |
| `H` / `L` | Panel left / right (right opens the preview) |

In both modes:

| Key | Action |
|---|---|
| `↓` / `↑` | Line down / up |
| `ctrl-alt-h` / `ctrl-alt-l` | Panel left / right (right opens the preview) |
| `ctrl-f` / `ctrl-u` | Page down / up |

## Keys to avoid

- `alt-<key>`: sway uses Alt as its modifier (`alt-h/j/k/l`, `alt-enter` and others). Check `~/.config/sway/config` before adding one.
- `ctrl-h/j/k/l`: used by tmux.
- `ctrl-alt-<key>`: may not reach the terminal on Windows/WSL, where it counts as AltGr. Use `H`, `L` and `O` in command mode there.
- `ctrl-alt-m`, `ctrl-alt-i`: terminals send these as `alt-enter` and `alt-tab`.

## Preview

Set in `preview_transformers` in `conf.hjson`:

- Source files are rendered by `bat`, using the theme in `~/.config/bat/config`. Each extension must be listed; there is no wildcard.
- `.json` files are formatted with `python3 -m json.tool`.
- Everything else uses broot's own preview.

## Skin

`skins/cyberdream.hjson` is used on dark terminals and `skins/white.hjson` on light ones. Both are chosen in `imports` in `conf.hjson`.

Symlinks are `#ffff00`, to match the override in neovim (`lua/plugins/tree.lua`).
