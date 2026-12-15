#!/usr/bin/env bash
# Shared secret / personal-info patterns for the dotfiles git hooks.
# Sourced by pre-commit and pre-push. Dependency-free: bash + grep only.

# High-confidence credential formats.
SECRET_PATTERNS=(
  'gh[pousr]_[A-Za-z0-9]{20,}'
  'github_pat_[A-Za-z0-9_]{20,}'
  'sk-ant-[A-Za-z0-9_-]{20,}'
  'sk-[A-Za-z0-9]{32,}'
  '(AKIA|ASIA)[0-9A-Z]{16}'
  'xox[baprs]-[A-Za-z0-9-]{10,}'
  'AIza[0-9A-Za-z_-]{35}'
  'glpat-[A-Za-z0-9_-]{20,}'
  'npm_[A-Za-z0-9]{36}'
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'
  'eyJhbGciOi[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.'
  '(Bearer|token|api[_-]?key|apikey|secret|password|passwd)[[:space:]]*[:=][[:space:]]*["'"'"']?[A-Za-z0-9_./+=-]{16,}'
)

# Paths that should never be committed, even inside an allowed directory.
SENSITIVE_PATH_RE='(^|/)(\.env(\.[^/]*)?|\.netrc|\.npmrc|\.pgpass|\.pypirc|id_(rsa|dsa|ecdsa|ed25519)(\.pub)?|.*\.(pem|key|p12|pfx|jks|keystore)|hosts\.yml|auth\.json|credentials(\.json)?|rclone\.conf|kubeconfig|.*\.(log|local|secret))$'
SENSITIVE_DIR_RE='(^|/)(\.aws|\.gnupg|\.docker|\.kube|\.config/gh|\.config/rclone|\.config/gcloud|\.config/azure|\.config/Code/User/globalStorage)(/|$)'

# Personal-looking addresses. These only warn (noreply/example/localhost are fine).
PII_EMAIL_RE='[A-Za-z0-9._%+-]+@(gmail|googlemail|outlook|hotmail|yahoo|proton|protonmail|icloud|live|me|mac)\.[a-z]+'

# Treat obvious placeholders as non-secrets so config templates stay committable.
is_placeholder() {
  case "$1" in
    *your*|*YOUR*|*example*|*EXAMPLE*|*changeme*|*CHANGEME*|*placeholder*|*PLACEHOLDER*|*xxxx*|*XXXX*|*'<'*|*'${'*|*'$'*|*'%'*) return 0 ;;
  esac
  return 1
}

# scan_paths <newline-separated paths> -> exit 1 if a sensitive path is present.
scan_paths() {
  local paths="$1" p found=0
  while IFS= read -r p; do
    [ -z "$p" ] && continue
    if [[ "$p" =~ $SENSITIVE_PATH_RE || "$p" =~ $SENSITIVE_DIR_RE ]]; then
      printf 'BLOCKED sensitive path: %s\n' "$p" >&2
      found=1
    fi
  done <<< "$paths"
  return $found
}

# scan_text <label> <text> -> exit 1 if a likely secret is present.
scan_text() {
  local label="$1" text="$2" pat line found=0
  local -A seen=()
  for pat in "${SECRET_PATTERNS[@]}"; do
    while IFS= read -r line; do
      [ -z "$line" ] && continue
      [ -n "${seen[$line]+x}" ] && continue
      seen[$line]=1
      if is_placeholder "$line"; then
        printf 'note: skipped possible false positive in %s: %s\n' "$label" "$line" >&2
        continue
      fi
      printf 'BLOCKED secret pattern in %s:\n  %s\n' "$label" "$line" >&2
      found=1
    done < <(printf '%s\n' "$text" | grep -nE -- "$pat" || true)
  done
  return $found
}

# warn_pii <label> <text>
warn_pii() {
  local label="$1" text="$2" line
  while IFS= read -r line; do
    [ -z "$line" ] && continue
    printf 'warning: personal-looking email in %s: %s\n' "$label" "$line" >&2
  done < <(printf '%s\n' "$text" | grep -nE -- "$PII_EMAIL_RE" || true)
}

# block_message
block_message() {
  cat >&2 <<'EOF'

Blocked by the dotfiles secret/PII guard.
Nothing was committed/pushed.

Fix it by removing the literal value and referencing an environment
variable, `pass`, `age`, or a private file outside this repo. If the
value was ever pushed, rotate it first - rewriting history is not enough.

False positive? Run the command once with --no-verify, then double-check
with: dotfiles git log -p -1
EOF
}
