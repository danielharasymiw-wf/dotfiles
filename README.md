# dotfiles

One tmux session per project, each with `claude`, `nvim` and `shell` windows, plus a
sidebar listing every project with Claude's state (working / finished / needs input).
Replaces cmux.

## Install (new Mac)

    git clone <this repo> ~/workspaces/wk/dotfiles
    ~/workspaces/wk/dotfiles/install.sh

Then quit and reopen Ghostty. Re-running the installer is safe.

## Keys (Ghostty sends them to tmux; prefix is Ctrl-s)

| Key | Action |
|---|---|
| Cmd-1…9 | Nth project (sidebar order) |
| Cmd-Shift-[ / ] | previous / next window |
| Cmd-N | open a project (fuzzy picker) |
| Cmd-Shift-W | close the project (asks first) |
| Cmd-T / Cmd-W | new / close window |
| Cmd-D / Cmd-Shift-D | split right / down |
| Ctrl-s O | open another copy of a project |
| Ctrl-s B | hide / show the sidebar in this window |
| Ctrl-s Ctrl-r | restore projects after a reboot |

`tp [-n] <dir>` opens a project from a shell. Click a project in the sidebar to switch.

## Layout

- `tmux/tmux.conf`: the tmux config (symlinked to `~/.tmux.conf`)
- `bin/`: the `tp*` scripts (symlinked into `~/.local/bin`)
- `ghostty/config.ghostty.template`: Ghostty keybinds; `@HOME@` is filled in on install
- `nvim/`: Neovim config, LazyVim based (symlinked to `~/.config/nvim`; `lazy-lock.json` pins plugins)
- `install.sh`: brew packages, tpm plugins, symlinks, Claude Code hooks

## Notes

- Ghostty's `Cmd`+digit keys only work as `cmd+digit_N` (physical key names).
- The sidebar searches `~/workspaces` for git repos (`bin/tp-pick`, `bin/tp-start`).
- The Claude hooks are merged into `~/.claude/settings.json` without touching your others.
