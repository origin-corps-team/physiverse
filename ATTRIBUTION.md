# Attribution and third-party notes

## Gauntlet Loop technique

The prompt-generation and blind Builder–Critic workflow is adapted from the Gauntlet Loop technique described by Matt Shumer and packaged as a skill by Jay E at RoboNuggets.

- Technique creator: Matt Shumer — https://github.com/mshumer
- Official packaged skill: Jay E / RoboNuggets — https://github.com/robonuggets/gauntlet-loop
- Official source license: Creative Commons Attribution 4.0 International (CC BY 4.0) — https://creativecommons.org/licenses/by/4.0/
- Official skill path inspected: .claude/skills/gauntlet-loop/SKILL.md

Physiverse independently adapts the method for code-only 3D assets, harness discovery, heavy hyperreal base construction, pre-Gauntlet engineering repair, proof-backed rendering, dual readiness gates, and internal Code/ design ideas.

This attribution supplements the repository's MIT license. The original third-party work remains subject to its CC BY 4.0 terms. Internal Code/ design reference remains in its source repository; internal source code is not copied into this skill.

## Merged Gauntlet components (vendored in this repository)

- `skills/gauntlet/` — merged Gauntlet skill with two vendored modes: `PROMPT_COMPILER.md` is the official RoboNuggets prompt-compiler skill above (CC BY 4.0 preserved in `skills/gauntlet/LICENSE-CC-BY.txt`); `EXECUTOR.md` + `AGENTS.md` are the Gauntlet Loop executor skill by duolahypercho (https://github.com/duolahypercho/gauntlet-loop), derived from Matt Shumer's original aim prompt in Claude-of-Duty (MIT preserved in `skills/gauntlet/LICENSE-MIT.txt`). It fills and runs the loop (fan-out builders, harsh separate critic, blind A/B) instead of only writing a prompt. The former `skills/physiverse-prompt/` skill is merged into `skills/physiverse/references/physiverse-prompt-skill.md`.
- `skills/loop/` — chain-final-stage entry point authored for this merged repository (no separate upstream): it delegates to the vendored `gauntlet` executor files and merges gauntlet + Physiverse prompts into one aim prompt before running.
