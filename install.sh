#!/usr/bin/env bash
set -euo pipefail

REPO="https://github.com/origin-corps-team/physiverse"
REF="${PHYSIVERSE_REF:-main}"
TARGET="both"
DEST="$PWD"
FORCE=0
DRY_RUN=0

usage() {
  cat <<'EOF'
Physiverse installer

Usage:
  ./install.sh [--target both|claude|codex] [--dest PATH] [--force] [--dry-run]

Options:
  --target   both (default), claude, or codex
  --dest     Project directory (default: current directory)
  --force    Back up and replace existing skill/agent/instruction paths
  --dry-run  Print intended changes without writing files
  --help     Show this help

For a remote install:
  curl -fsSL https://raw.githubusercontent.com/origin-corps-team/physiverse/main/install.sh | bash -s -- --target both --dest .
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --target) TARGET="$2"; shift 2 ;;
    --dest|--destination) DEST="$2"; shift 2 ;;
    --force) FORCE=1; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    --help|-h) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
done

case "$TARGET" in
  both|claude|codex) ;;
  *) echo "Invalid --target: $TARGET (expected both, claude, or codex)" >&2; exit 2 ;;
esac

SCRIPT_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd -P || pwd)"
SOURCE_ROOT=""
TEMP_ROOT=""

if [ -f "$SCRIPT_DIR/skills/physiverse/SKILL.md" ] && [ -f "$SCRIPT_DIR/README.md" ]; then
  SOURCE_ROOT="$SCRIPT_DIR"
else
  command -v curl >/dev/null 2>&1 || { echo "curl is required for remote installation." >&2; exit 2; }
  command -v tar >/dev/null 2>&1 || { echo "tar is required for remote installation." >&2; exit 2; }
  TEMP_ROOT="$(mktemp -d)"
  trap 'rm -rf "$TEMP_ROOT"' EXIT
  ARCHIVE="$TEMP_ROOT/physiverse.tar.gz"
  echo "Fetching Physiverse ($REF) from GitHub..."
  curl -fsSL "$REPO/archive/refs/heads/$REF.tar.gz" -o "$ARCHIVE"
  tar -xzf "$ARCHIVE" -C "$TEMP_ROOT"
  SOURCE_ROOT="$(find "$TEMP_ROOT" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  [ -n "$SOURCE_ROOT" ] || { echo "Could not locate the extracted Physiverse repository." >&2; exit 2; }
fi

if [ "$DRY_RUN" -eq 1 ]; then
  case "$DEST" in /*) ;; *) DEST="$PWD/$DEST" ;; esac
else
  mkdir -p "$DEST"
  DEST="$(cd "$DEST" && pwd -P)"
fi

backup_path() {
  printf '%s.physiverse-backup-%s' "$1" "$(date -u +%Y%m%dT%H%M%SZ)"
}

same_directory() {
  [ -d "$1" ] && [ -d "$2" ] && [ "$(cd "$1" && pwd -P)" = "$(cd "$2" && pwd -P)" ]
}

install_directory() {
  src="$1"
  dst="$2"
  if [ -d "$dst" ]; then
    if same_directory "$src" "$dst"; then
      echo "Already present in source repository: $dst"
      return
    fi
    if [ "$FORCE" -eq 1 ]; then
      backup="$(backup_path "$dst")"
      if [ "$DRY_RUN" -eq 1 ]; then
        echo "DRY RUN: back up $dst to $backup, then install $src"
        return
      fi
      mv "$dst" "$backup"
      echo "Backed up existing directory: $backup"
    else
      echo "Preserving existing directory (use --force to replace): $dst"
      return
    fi
  elif [ -e "$dst" ]; then
    if [ "$FORCE" -eq 1 ]; then
      backup="$(backup_path "$dst")"
      if [ "$DRY_RUN" -eq 1 ]; then
        echo "DRY RUN: back up $dst to $backup, then install $src"
        return
      fi
      mv "$dst" "$backup"
      echo "Backed up existing path: $backup"
    else
      echo "Preserving existing path (use --force to replace): $dst"
      return
    fi
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "DRY RUN: install $src -> $dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp -R "$src" "$dst"
  echo "Installed: $dst"
}

install_file() {
  src="$1"
  dst="$2"
  if [ -f "$dst" ]; then
    if [ "$src" -ef "$dst" ] || cmp -s "$src" "$dst"; then
      echo "Already present: $dst"
      return
    fi
    if [ "$FORCE" -eq 1 ]; then
      backup="$(backup_path "$dst")"
      if [ "$DRY_RUN" -eq 1 ]; then
        echo "DRY RUN: back up $dst to $backup, then install $src"
        return
      fi
      mv "$dst" "$backup"
      echo "Backed up existing file: $backup"
    else
      echo "Preserving existing file (use --force to replace): $dst"
      return
    fi
  elif [ -e "$dst" ]; then
    if [ "$FORCE" -eq 1 ]; then
      backup="$(backup_path "$dst")"
      if [ "$DRY_RUN" -eq 1 ]; then
        echo "DRY RUN: back up $dst to $backup, then install $src"
        return
      fi
      mv "$dst" "$backup"
      echo "Backed up existing path: $backup"
    else
      echo "Preserving existing path (use --force to replace): $dst"
      return
    fi
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "DRY RUN: install $src -> $dst"
    return
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  echo "Installed: $dst"
}

if [ "$TARGET" = "both" ] || [ "$TARGET" = "codex" ]; then
  install_directory "$SOURCE_ROOT/skills/physiverse" "$DEST/.agents/skills/physiverse"
  install_directory "$SOURCE_ROOT/skills/gauntlet" "$DEST/.agents/skills/gauntlet"
  install_directory "$SOURCE_ROOT/skills/loop" "$DEST/.agents/skills/loop"
fi

if [ "$TARGET" = "both" ] || [ "$TARGET" = "claude" ]; then
  install_directory "$SOURCE_ROOT/skills/physiverse" "$DEST/.claude/skills/physiverse"
  install_directory "$SOURCE_ROOT/skills/gauntlet" "$DEST/.claude/skills/gauntlet"
  install_directory "$SOURCE_ROOT/skills/loop" "$DEST/.claude/skills/loop"
  for agent_file in "$SOURCE_ROOT"/.claude/agents/physiverse-*.md; do
    [ -f "$agent_file" ] || continue
    install_file "$agent_file" "$DEST/.claude/agents/$(basename "$agent_file")"
  done
fi

install_file "$SOURCE_ROOT/AGENTS.md" "$DEST/AGENTS.md"
install_file "$SOURCE_ROOT/CLAUDE.md" "$DEST/CLAUDE.md"

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run complete."
else
  echo "Physiverse installation complete."
  echo "Reload the target project/harness and invoke the physiverse, gauntlet or loop skill."
fi
