#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

bash -n "$ROOT/install.sh"
mkdir -p "$TMP/project/.claude/agents"
printf 'pre-existing-user-agent\n' > "$TMP/project/.claude/agents/user-agent.md"
"$ROOT/install.sh" --target both --dest "$TMP/project"

test -f "$TMP/project/.agents/skills/physiverse/SKILL.md"
test -f "$TMP/project/.agents/skills/gauntlet/SKILL.md"
test -f "$TMP/project/.agents/skills/loop/SKILL.md"
test -f "$TMP/project/.claude/skills/physiverse/SKILL.md"
test -f "$TMP/project/.claude/skills/gauntlet/SKILL.md"
test -f "$TMP/project/.claude/skills/loop/SKILL.md"
test -f "$TMP/project/.claude/agents/physiverse-ground.md"
test -f "$TMP/project/.claude/agents/physiverse-sky.md"
test -f "$TMP/project/AGENTS.md"
test -f "$TMP/project/CLAUDE.md"

# A second run must preserve user-created content in existing install paths.
printf 'user-owned\n' > "$TMP/project/.claude/agents/user-agent.md"
"$ROOT/install.sh" --target both --dest "$TMP/project" >/dev/null
test -f "$TMP/project/.claude/agents/user-agent.md"
grep -q 'user-owned' "$TMP/project/.claude/agents/user-agent.md"

# Target-specific installs must not populate the other skill root.
"$ROOT/install.sh" --target codex --dest "$TMP/codex"
test -f "$TMP/codex/.agents/skills/physiverse/SKILL.md"
test -f "$TMP/codex/.agents/skills/loop/SKILL.md"
test ! -e "$TMP/codex/.claude/skills"
"$ROOT/install.sh" --target claude --dest "$TMP/claude"
test -f "$TMP/claude/.claude/skills/physiverse/SKILL.md"
test -f "$TMP/claude/.claude/skills/gauntlet/SKILL.md"
test -f "$TMP/claude/.claude/agents/physiverse-sky.md"
test ! -e "$TMP/claude/.agents/skills"

# Dry-run must not create the requested destination.
"$ROOT/install.sh" --dry-run --target both --dest "$TMP/dry-run" >/dev/null
test ! -e "$TMP/dry-run"

echo "PASS: installer shell smoke tests"
