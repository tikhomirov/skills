#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/tikhomirov/skills.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=0
PASSTHRU=()

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1; PASSTHRU+=("$arg") ;;
    --help|-h)
      cat <<'EOF'
Skills installer

Usage:
  ./install.sh [--dry-run] [skill ...]

Installs the skill collection globally. For AKS memory, history and automatic
skill syncing, install https://github.com/tikhomirov/aks instead.
EOF
      exit 0
      ;;
    *) PASSTHRU+=("$arg") ;;
  esac
done

if [ -x "$SCRIPT_DIR/bin/skills-install" ]; then
  SRC="$SCRIPT_DIR"
else
  if [ "$DRY_RUN" -eq 1 ]; then
    SRC="$(mktemp -d "${TMPDIR:-/tmp}/skills-install-XXXXXX")"
    trap 'rm -rf "$SRC"' EXIT
    echo "⬇ Checking installer from $REPO_URL (dry-run)..."
  else
    SRC="${SKILLS_REPO_DIR:-$HOME/.local/share/skills/repo}"
    if [ -d "$SRC/.git" ]; then
      echo "⬆ Updating $SRC..."
      git -C "$SRC" pull --ff-only >/dev/null 2>&1 || echo "! Не удалось обновить, использую текущую версию."
    fi
  fi
  if [ ! -x "$SRC/bin/skills-install" ]; then
    echo "⬇ Downloading skills from $REPO_URL..."
    mkdir -p "$(dirname "$SRC")"
    git clone --depth 1 "$REPO_URL" "$SRC" >/dev/null 2>&1
  fi
fi

ARGS=(--global)
for arg in "${PASSTHRU[@]:-}"; do
  [ -n "$arg" ] || continue
  [ "$arg" = "--global" ] || [ "$arg" = "-g" ] || ARGS+=("$arg")
done

node "$SRC/bin/skills-install" "${ARGS[@]}"
