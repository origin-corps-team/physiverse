# Physiverse

**Physiverse is a portable, harness-agnostic Agent Skill for 3D-native scene creation, physical simulation, rendering, domain-specialist orchestration, and evidence-based quality iteration.** It is not a standalone application, renderer, or physics engine.

The user chooses the asset-authoring mode per task:

- **Blender mode:** create the scene and assets inside Blender, using only Blender capabilities actually available through the harness.
- **Code mode:** author the scene and every deliverable asset from code, without Blender.
- **Unspecified:** ask one direct mode-selection question through the harness's real question tool before creating assets.

Physiverse discovers capabilities exposed by the active agent harness and orchestrates them. It never silently switches modes when a requested tool is unavailable.

## What's included

- **physiverse** — mode selection, scene-domain inventory, focused specialist orchestration, 3D creation, simulation, rendering, artifact verification, pre-Gauntlet self-repair, and gated Gauntlet execution.
- **gauntlet** — merged Gauntlet Loop skill: compiler mode writes one paste-ready gauntlet prompt; executor mode fills and runs the aim prompt with fan-out builders and a harsh blind critic. Physiverse's own prompt compilation lives inside `physiverse` as its Prepare-prompt mode.
- **AGENTS.md / CLAUDE.md** — shared repository and agent operating instructions.
- **.claude/agents/** — dedicated Claude Code specialists for terrain/ground, sky/atmosphere, water, vegetation, structures, props, materials, lighting, camera, physics, animation, effects, evidence audit, render QA, and blind criticism.
- **install.sh / install.ps1** — safe installers for macOS/Linux and Windows PowerShell.
- **tests/** and **.github/workflows/validate.yml** — installer/package smoke checks and a real-model test plan.

## Merged Gauntlet skill

The Gauntlet Loop set is merged into a single `skills/gauntlet/` skill with two modes: compiler mode (`PROMPT_COMPILER.md`, official RoboNuggets prompt skill, CC BY 4.0) writes one paste-ready prompt against a named quality bar; executor mode (`EXECUTOR.md` + `AGENTS.md`, duolahypercho's fill-and-run skill, MIT) fills Matt Shumer's aim prompt and runs it in self-paced builder/critic rounds until you stop it. The user-facing command chain is `/physiverse -> /gauntlet -> /loop`: the `physiverse` skill in Prepare-prompt mode (formerly `physiverse-prompt`, now merged at `references/physiverse-prompt-skill.md`) compiles the Physiverse Diffusion Prompt and triggers `gauntlet` compiler mode, which compiles the gauntlet prompt and, when the user sends "Go.", runs `gauntlet` executor mode (`/loop`) as the final stage. `skills/physiverse/` Phase 5 executes through `gauntlet` executor mode after both readiness gates pass. Both installers install the three folders in `skills/`: `physiverse`, `gauntlet` and `loop` (the `/loop` chain-final-stage entry point, delegating to the gauntlet executor files). See `ATTRIBUTION.md` for upstream credits and licenses.

## Quick start

Clone the repository:

```bash
git clone https://github.com/origin-corps-team/physiverse.git
cd physiverse
```

Install both portable Agent Skills and Claude Code specialists into the current project:

**macOS / Linux**
```bash
./install.sh --target both
```

**Windows PowerShell**
```powershell
.\install.ps1 -Target Both
```

By default, installation targets the current directory and does not overwrite existing skill folders, agent definitions, AGENTS.md, or CLAUDE.md. Existing paths are skipped safely. Use `--force` (PowerShell: `-Force`) to replace them after the installer makes timestamped backups.

## Install directly from the GitHub URL

Run from the project directory where you want Physiverse installed.

**macOS / Linux**
```bash
curl -fsSL https://raw.githubusercontent.com/origin-corps-team/physiverse/main/install.sh | bash -s -- --target both --dest .
```

**Windows PowerShell**
```powershell
$installer = (Invoke-RestMethod "https://raw.githubusercontent.com/origin-corps-team/physiverse/main/install.ps1")
& ([scriptblock]::Create($installer)) -Target Both -Destination (Get-Location).Path
```

The remote installer downloads the repository archive into a temporary folder, installs the selected package paths, and cleans up its temporary files. To pin a branch, set `PHYSIVERSE_REF` before running the script or pass `-Ref` to the PowerShell installer.

## Installer options

Shell installer:

```bash
./install.sh --target both --dest /path/to/project
./install.sh --target claude
./install.sh --target codex
./install.sh --dry-run
./install.sh --force
```

PowerShell installer:

```powershell
.\install.ps1 -Target Both -Destination C:\path\to\project
.\install.ps1 -Target Claude
.\install.ps1 -Target Codex
.\install.ps1 -DryRun
.\install.ps1 -Force
```

- `both` installs to `.agents/skills/` and `.claude/skills/`, plus Claude specialists in `.claude/agents/`.
- `claude` installs Claude Code skills and specialist agent definitions.
- `codex` installs skills to `.agents/skills/`.
- The root `AGENTS.md` and `CLAUDE.md` instruction files are installed when absent.
- Existing destinations are preserved unless force is explicitly requested; force creates a timestamped backup before replacement.

## Use and test

After installation, open or reload the target project in the chosen harness and invoke the skill by its discovered name (`physiverse` or `physiverse-prompt`). Claude Code also exposes the installed skill directories under `.claude/skills/` and the specialist profiles under `.claude/agents/`.

For the first real-model smoke test, use [tests/INSTALL_SMOKE_TEST.md](tests/INSTALL_SMOKE_TEST.md). The full acceptance plan is [tests/REAL_MODEL_TEST_PLAN.md](tests/REAL_MODEL_TEST_PLAN.md); prompt fixtures are in [tests/PROMPT_FIXTURES.md](tests/PROMPT_FIXTURES.md).

The installer smoke tests validate package layout and safe installation behavior. They do **not** prove that a model actually spawned the specialists, that Blender is installed, or that a 3D scene rendered. Real-model execution status must be recorded separately.

## Workflow

1. Discover the current harness's actual tools and schemas.
2. Select Blender or pure-code authoring from the user's explicit instruction; ask through the question tool only when unspecified.
3. Inventory the scene and assign one dedicated specialist sub-agent per applicable domain when the harness supports genuine sub-agents. Ground, sky, water, lighting, structures, and other systems receive separate bounded assignments.
4. Build the high-fidelity base using the selected mode and actual simulation/rendering capabilities.
5. Detect, diagnose, repair, and retest engineering bugs.
6. Pass separate Scene-Quality and Engineering-Readiness gates, including specialist coverage.
7. Only then run the independent Builder–Critic Gauntlet.

Physiverse does not build its own renderer or physics engine. It orchestrates existing harness tools and code-capable services. If the requested mode's capability is missing, report the blocker; do not silently use the other mode. If the harness has no sub-agent feature, use sequential role passes and never claim parallel agents ran.

## Layout

```text
AGENTS.md
CLAUDE.md
.claude/
  README.md
  agents/
  skills/
skills/
  physiverse/
    SKILL.md
    references/
    scripts/
  gauntlet/
    SKILL.md
    PROMPT_COMPILER.md / EXECUTOR.md + executor docs
  loop/
    SKILL.md
_wt/
  <agent-slug>/    (gitignored agent worktrees — docs/WORKTREE_SYSTEM.md)
docs/
  DUAL_REALITY_QUALITY_BAR.md
  GAUNTLET_LOOP.md
  GAUNTLET_MERGE_NOTES.md
tests/
  INSTALL_SMOKE_TEST.md
  REAL_MODEL_TEST_PLAN.md
  PROMPT_FIXTURES.md
install.sh
install.ps1
```

## PROVENANCE

The Gauntlet method is based on the [official Gauntlet Loop repository](https://github.com/robonuggets/gauntlet-loop). Physiverse adapts the technique to 3D scene creation and adds domain-specialist coverage, mode-specific asset provenance, engineering readiness, and a Dual Reality Quality Bar.

Read the implementation notes and source lineage:

- [Dual Reality Quality Bar](docs/DUAL_REALITY_QUALITY_BAR.md)
- [Merged Gauntlet Loop protocol](docs/GAUNTLET_LOOP.md)
- [Gauntlet merge and implementation notes](docs/GAUNTLET_MERGE_NOTES.md)
- [Domain-specialist orchestration contract](skills/physiverse/references/subagent-orchestration.md)
- [Asset authoring modes and worker contract](skills/physiverse/references/asset-authoring-modes.md)
- [Pre-Gauntlet readiness gates](skills/physiverse/references/pre-gauntlet-readiness.md)
- [Attribution and source credits](ATTRIBUTION.md)
- [Repository license](LICENSE)

The official technique is credited to Matt Shumer; the official skill packaging is credited to Jay E / RoboNuggets. See [ATTRIBUTION.md](ATTRIBUTION.md) and [docs/GAUNTLET_MERGE_NOTES.md](docs/GAUNTLET_MERGE_NOTES.md) for the exact distinction. Internal Code/ design is treated as a reference; placeholder runtime code is not represented as a working engine.

## Honest status

This repository contains portable skill instructions, agent role definitions, references, installers, package checks, prompt fixtures, and an artifact-integrity verifier. It does not bundle Blender, a renderer, a physics engine, a model, or a harness runtime. Actual execution depends on tools available in the target harness. The real-model test plan remains a plan until run results and evidence are recorded.
