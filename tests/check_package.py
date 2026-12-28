#!/usr/bin/env python3
"""Static package checks for the Physiverse repository."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

required = [
    "AGENTS.md",
    "CLAUDE.md",
    ".claude/README.md",
    ".claude/skills/physiverse/SKILL.md",
    ".claude/skills/gauntlet/SKILL.md",
    ".claude/skills/loop/SKILL.md",
    "skills/physiverse/SKILL.md",
    "skills/physiverse/references/physiverse-prompt-skill.md",
    "skills/gauntlet/SKILL.md",
    "skills/gauntlet/PROMPT_COMPILER.md",
    "skills/gauntlet/EXECUTOR.md",
    "skills/loop/SKILL.md",
    "skills/physiverse/references/subagent-orchestration.md",
    "install.sh",
    "install.ps1",
    "tests/test_installers.sh",
    "tests/test_installers.ps1",
    "tests/INSTALL_SMOKE_TEST.md",
    "docs/WORKTREE_SYSTEM.md",
    ".github/PULL_REQUEST_TEMPLATE.md",
]
missing = [item for item in required if not (ROOT / item).is_file()]
if missing:
    raise SystemExit("Missing package files: " + ", ".join(missing))

readme = (ROOT / "README.md").read_text(encoding="utf-8")
for link in (
    "docs/DUAL_REALITY_QUALITY_BAR.md",
    "docs/GAUNTLET_LOOP.md",
    "docs/GAUNTLET_MERGE_NOTES.md",
    "skills/physiverse/references/subagent-orchestration.md",
    "ATTRIBUTION.md",
    "LICENSE",
):
    if f"]({link})" not in readme:
        raise SystemExit(f"README provenance link missing: {link}")

skill = (ROOT / "skills/physiverse/SKILL.md").read_text(encoding="utf-8")
for phrase in ("Scene Domain Coverage Matrix", "one dedicated sub-agent per applicable domain",
               "ground and sky", "references/subagent-orchestration.md"):
    if phrase not in skill:
        raise SystemExit(f"Core orchestration rule missing from skill: {phrase}")

orchestration = (ROOT / "skills/physiverse/references/subagent-orchestration.md").read_text(encoding="utf-8")
if "_wt/wt/<slug>" not in orchestration:
    raise SystemExit("Worktree system missing from orchestration reference: _wt/wt/<slug>")

agents_dir = ROOT / ".claude/agents"
profiles = sorted(agents_dir.glob("physiverse-*.md"))
if len(profiles) < 12:
    raise SystemExit(f"Expected at least 12 specialist profiles, found {len(profiles)}")
for name in ("physiverse-ground.md", "physiverse-sky.md", "physiverse-gauntlet-critic.md"):
    if not (agents_dir / name).is_file():
        raise SystemExit(f"Missing key specialist profile: {name}")

print(f"PASS: package layout, provenance links, and {len(profiles)} agent profiles")
