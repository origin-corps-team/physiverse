# Gauntlet Merge Notes

## Official prompt-oriented Gauntlet inspected

Repository: https://github.com/robonuggets/gauntlet-loop

Observed layout:
- .claude/skills/gauntlet-loop/SKILL.md
- README.md
- LICENSE
- assets/banner.png

The official skill produces one short prompt for a fresh agent session. Core ideas: named/fetchable/comparable Quality Bar, actual reference retrieval, separate fresh-context critic, blind A/B comparison, largest-gap feedback, no fixed-round success, and vendor-neutral substitutions.

## Internal Code/ Gauntlet inspected

Repository: https://github.com/origin-corps/code

Relevant files:
- .agents/skills/cf-popular-skills/gauntlet-loop/gauntlet-loop.md
- .agents/skills/cf-popular-skills/gauntlet-loop/GAUNTLET_ULTIMATE.md
- windows/ingot/apps/cli/packages/mad/gauntlet/src/index.ts
- windows/sonar/merger/code-fusion-dead-20261101/packages/cf/src/mad/utils/advanced-gauntlet.ts

Retained design ideas: Goal → Split → Build → Blind Critic → Compare → Win/iterate; separate builder/critic; targeted fix, escalation, alternate builders, redesign; persistent state, bar hashes, evidence, checkpoint/resume, resource/user-stop safeguards; specialist visual/physics/runtime/performance/adversarial review.

## Runtime caveat

The inspected internal TypeScript class has placeholders: acquisition returns input unchanged, splitting is minimal, critic returns a fixed tie, and gate checks are not substantive verification. The advanced multi-critic experiment simulates critic results, uses random score components and a non-SHA placeholder hash, and contains placeholder conformance/regression checks. Those are not production proof; Physiverse does not copy them as working runtime.

## Physiverse merge

Two portable skills:
1. **physiverse** — discovers the selected authoring route (Blender or pure code), orchestrates real simulation/rendering tools, performs pre-Gauntlet engineering self-repair, verifies artifacts, and runs the gated Gauntlet.
2. **physiverse-prompt** — compiles a user goal into one paste-ready Physiverse Diffusion Prompt, resolving Blender/code mode first and combining official real-bar prompt style with internal Code/ orchestration, escalation, state, and checkpoint ideas.

The Gauntlet is separate from pre-Gauntlet engineering repair. Scene quality and engineering readiness are independent mandatory gates.

## Authoring-mode policy

A generic 3D request does not imply Blender or pure code. Explicit Blender request selects Blender; explicit pure-code/no-Blender request selects Code; otherwise ask one concise question using the harness's real question tool. Apply the answer consistently to all assets/sub-models. If a requested backend is unavailable, report BLOCKED instead of silently switching.

## Portability

Each skill is a directory containing SKILL.md and supporting references/scripts. Install the complete directory into the target harness's documented discovery path. Discover runtime tool names rather than hardcoding them. "Physiverse Diffusion Prompt" names a prompt format, not a bundled diffusion image generator.
