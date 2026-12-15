#!/usr/bin/env bash
# Install the versioned dotfiles git hooks into the bare repo's hooks dir.
# Run this after cloning on a new machine, or after `git lfs install`
# rewrites the hooks in ~/.dotfiles/hooks.
set -eu

repo="${DOTFILES_DIR:-$HOME/.dotfiles}"
src="$(cd "$(dirname "$0")" && pwd)/hooks"
dest="$repo/hooks"

[ -d "$src" ] || { echo "error: hook sources not found in $src" >&2; exit 1; }
mkdir -p "$dest"

for hook in pre-commit pre-push secret-scan-lib.sh; do
  target="$dest/$hook"
  chmod +x "$src/$hook"

  if [ -e "$target" ] && [ ! -L "$target" ]; then
    if cmp -s "$src/$hook" "$target"; then
      rm -f "$target"
    else
      mv "$target" "$target.bak.$(date +%s)"
    fi
  fi

  ln -sfn "$src/$hook" "$target"
done

echo "Installed dotfiles hooks into $dest"
