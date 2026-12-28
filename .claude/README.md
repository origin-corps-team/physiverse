# Claude Code integration

This directory provides repository-local Claude Code wiring.

## Skills

- `.claude/skills/physiverse/SKILL.md` is a launcher for the canonical package at `skills/physiverse/`.
- `.claude/skills/gauntlet/SKILL.md` is a launcher for the canonical package at `skills/gauntlet/`.
- `.claude/skills/loop/SKILL.md` is a launcher for the canonical package at `skills/loop/`.

When installed into another project, `install.sh` / `install.ps1` copy the **complete** canonical skill directories (including references and scripts) into that project's `.claude/skills/`. The installed skill does not depend on this repository being present.

## Agent profiles

The reusable domain specialists are in `.claude/agents/`. Each agent owns a narrow scene or review domain. The orchestrator must first build a coverage matrix, then invoke one specialist per applicable domain when true sub-agent support is available.

## Setup

From a cloned Physiverse repository:

```bash
./install.sh --target claude --dest /path/to/your/project
```

PowerShell:

```powershell
.\install.ps1 -Target Claude -Destination C:\path\to\your\project
```

The installers preserve existing destinations by default. Use the explicit force option only when you intend to replace existing paths; timestamped backups are created first.
