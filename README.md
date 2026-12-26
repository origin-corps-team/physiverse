# Physiverse

**Physiverse is a portable, harness-agnostic Agent Skill for 3D creation, physical simulation, rendering, and quality iteration.** It is not a standalone application, renderer, or physics engine.

The user chooses the asset-authoring mode per task:

- **Blender mode:** create the scene and assets inside Blender, using only Blender capabilities actually available through the harness.
- **Code mode:** author the scene and every deliverable asset from code, without Blender.
- **Unspecified:** ask one direct mode-selection question through the harness's real question tool before creating assets.

Physiverse discovers capabilities exposed by the active agent harness and orchestrates them. It never silently switches modes when a requested tool is unavailable.

## Included skills

- **physiverse** — performs mode selection, 3D creation, simulation, rendering, artifact verification, pre-Gauntlet self-repair, and gated Gauntlet execution.
- **physiverse-prompt** — converts a user's goal into one paste-ready **Physiverse Diffusion Prompt**, merging the official prompt-oriented Gauntlet method with the internal Code/ Gauntlet design.

## Layout

```text
skills/
  physiverse/
    SKILL.md
    references/
    scripts/
  physiverse-prompt/
    SKILL.md
    references/
docs/
  DUAL_REALITY_QUALITY_BAR.md
  GAUNTLET_LOOP.md
  GAUNTLET_MERGE_NOTES.md
tests/
  REAL_MODEL_TEST_PLAN.md
  PROMPT_FIXTURES.md
ATTRIBUTION.md
LICENSE
README.md
```

## Install

Copy each complete skill directory, including references and scripts, into a directory discovered by the harness.

Codex / repository-local skills:
```bash
mkdir -p .agents/skills
cp -R skills/physiverse .agents/skills/
cp -R skills/physiverse-prompt .agents/skills/
```

Claude Code:
```bash
mkdir -p .claude/skills
cp -R skills/physiverse .claude/skills/
cp -R skills/physiverse-prompt .claude/skills/
```

For other Agent Skills-compatible harnesses, use their documented skill discovery path. Do not copy only SKILL.md.

## Workflow

1. Discover the current harness's actual tools and schemas.
2. Select Blender or pure-code authoring from the user's explicit instruction; ask through the question tool only when unspecified.
3. Build the high-fidelity base using the selected mode and actual simulation/rendering capabilities.
4. Detect, diagnose, repair, and retest engineering bugs.
5. Pass separate Scene-Quality and Engineering-Readiness gates.
6. Only then run the independent Builder–Critic Gauntlet.

Physiverse does not build its own renderer or physics engine. It orchestrates existing harness tools and code-capable services. If the requested mode's capability is missing, report the blocker; do not silently use the other mode.

## Testing

See tests/REAL_MODEL_TEST_PLAN.md and tests/PROMPT_FIXTURES.md. The plan is prepared but **has not been run against a real model**. A written model claim is not a test result.

The artifact manifest checker is skills/physiverse/scripts/verify_artifact_manifest.py. It verifies file presence, provenance, size, and SHA-256; it does not judge visual or physical quality.

## Provenance

- docs/DUAL_REALITY_QUALITY_BAR.md
- docs/GAUNTLET_LOOP.md
- docs/GAUNTLET_MERGE_NOTES.md
- ATTRIBUTION.md

The official Gauntlet technique is attributed to Matt Shumer and packaged skill to Jay E / RoboNuggets. Internal Code/ design is treated as a reference; placeholder runtime code is not copied as working implementation.

## Honest status

This repository contains portable skill instructions, references, prompt fixtures, and an artifact-integrity verifier. It does not bundle Blender, a renderer, a physics engine, a model, or a harness runtime. Actual execution depends on tools available in the target harness.
