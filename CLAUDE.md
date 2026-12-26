# Physiverse — Claude Code project instructions

Read `AGENTS.md` as the shared operating contract. For any 3D task, load the `physiverse` skill and follow its references; for prompt-only work, load `physiverse-prompt`.

## Specialist team

Use the profiles in `.claude/agents/` as separate scoped sub-agents whenever Claude Code's agent orchestration is available. Inventory the scene first, then dispatch one agent per applicable domain. In particular:
- `physiverse-ground` owns ground and terrain;
- `physiverse-sky` owns sky and atmosphere;
- water, vegetation, structures, props, materials, lighting, camera, physics, animation, and effects each have their own specialist;
- `physiverse-reality-auditor` checks evidence and reference fidelity;
- `physiverse-render-qa` checks workflow and artifacts;
- `physiverse-gauntlet-critic` is reserved for fresh-context blind comparison and must not build the candidate.

Do not invoke every specialist indiscriminately. Use the coverage matrix: every applicable domain gets its own specialist; not-applicable domains receive a reason. Do not merge distinct domains into one generalist worker to save calls.

Each worker inherits the user's selected BLENDER or CODE mode. Workers must use isolated outputs; only one owner edits shared scene state at a time. Integrate serially, inspect evidence, and keep both readiness gates mandatory.

If the active model/harness cannot spawn real sub-agents or fresh contexts, say so and use separately labelled sequential role passes. Never claim that parallel work or independent blind review occurred when it did not.

## Repo-local skill launchers

The repo-local Claude skill entrypoints under `.claude/skills/` direct to the canonical, full skill packages in `skills/`. The installer copies those full packages into a target project's `.claude/skills/` so the installed skills are self-contained.
