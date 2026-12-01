#!/usr/bin/env bash
# Sets up tmux + Ghostty with the project sidebar on a Mac. Safe to re-run:
# existing files are moved to <name>.bak (or <name>.bak-<time> if that is taken)
# before being replaced by symlinks into this repo.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

backup() {
  [ -e "$1" ] && [ ! -L "$1" ] || return 0
  local b="$1.bak"; [ -e "$b" ] && b="$1.bak-$(date +%Y%m%d%H%M%S)"
  mv "$1" "$b"
}

echo "==> Homebrew packages"
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
brew install tmux fzf python3 git terminal-notifier
brew list --cask ghostty >/dev/null 2>&1 || brew install --cask ghostty

echo "==> Scripts to ~/.local/bin"
mkdir -p "$HOME/.local/bin"
for f in "$here"/bin/*; do
  ln -sf "$f" "$HOME/.local/bin/$(basename "$f")"
done
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *)
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"
  echo "    added ~/.local/bin to PATH in ~/.zshrc (open a new shell)";;
esac

echo "==> tmux config and plugins"
backup "$HOME/.tmux.conf"
ln -sf "$here/tmux/tmux.conf" "$HOME/.tmux.conf"
[ -d "$HOME/.tmux/plugins/tpm" ] || git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
"$HOME/.tmux/plugins/tpm/bin/install_plugins"

echo "==> Neovim config (LazyVim; plugins install on first launch)"
brew install neovim ripgrep fd
mkdir -p "$HOME/.config"
backup "$HOME/.config/nvim"
ln -sfn "$here/nvim" "$HOME/.config/nvim"

echo "==> Ghostty config"
gdir="$HOME/Library/Application Support/com.mitchellh.ghostty"
mkdir -p "$gdir"
backup "$gdir/config.ghostty"
sed "s|@HOME@|$HOME|g" "$here/ghostty/config.ghostty.template" > "$gdir/config.ghostty"

echo "==> Claude Code hooks (sidebar status + notifications)"
python3 - <<'PY'
import json, os
p = os.path.expanduser("~/.claude/settings.json")
os.makedirs(os.path.dirname(p), exist_ok=True)
d = json.load(open(p)) if os.path.exists(p) else {}
hooks = d.setdefault("hooks", {})
# Notification only for prompts that block Claude, not the "still waiting" nudge
# it sends after a minute idle (that would turn a finished project red).
for event, state, matcher in [
    ("UserPromptSubmit", "working", ""),
    ("Stop", "done", ""),
    ("Notification", "needs-input", "permission_prompt|elicitation_dialog"),
    ("SessionEnd", "idle", ""),
]:
    cmd = f"tp-claude-state {state}"
    entries = hooks.setdefault(event, [])
    mine = [e for e in entries if any(h.get("command") == cmd for h in e.get("hooks", []))]
    if mine:
        for e in mine:
            e["matcher"] = matcher
    else:
        entries.append({"matcher": matcher, "hooks": [{"type": "command", "command": cmd, "async": True}]})
json.dump(d, open(p, "w"), indent=2)
PY

echo
echo "Done. Quit and reopen Ghostty (Cmd-Q). Open a project with: tp ~/path/to/repo"
