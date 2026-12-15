# .dotfiles

## Version Control

```sh
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
```

## Git Hooks

Versioned hooks live in `~/.config/dotfiles/hooks/` and guard against committing
secrets or personal data. Git runs hooks from the git directory (`~/.dotfiles/hooks/`),
which is not tracked, so install them after cloning on a new machine, or after
`git lfs install` has rewritten the hooks:

```sh
~/.config/dotfiles/install-hooks.sh
```

The installer symlinks `pre-commit`, `pre-push`, and `secret-scan-lib.sh` into the
repo's hooks directory and leaves the existing Git LFS hooks in place. Re-run it
whenever those symlinks are replaced.

## Gist

Commit local `~/.editorconfig` to update remote `.editorconfig` at github gist

```sh
gh gist edit 1a8a58ef904447ae273499c342c39bde -a ~/.editorconfig
```

Get remote gist `.editorconfig` to local

```sh
curl -L https://gist.githubusercontent.com/odezzshuuk/1a8a58ef904447ae273499c342c39bde/raw/01a12557b41950c6573623d7ad55d9f658989d7a/.editorconfig -o .editorconfig
```

## Local bash script name convention

- `script.sh` for being called by other script 
- `script` for manually call in terminal

