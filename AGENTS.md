# Physiverse — AGENTS.md

These instructions govern agents working in this repository and models executing the Physiverse skill.

## Start here

- Read this file before changing the repository or building a scene.
- For 3D work, load `skills/physiverse/SKILL.md` and the references it names.
- For prompt compilation, load `skills/physiverse-prompt/SKILL.md`.
- Claude Code's repository-specific wiring and specialists are documented in `.claude/README.md`.
- Treat `skills/` as the canonical portable Agent Skills source. The installer materializes those complete skill directories into target harness paths.

## Hard constraints

1. **Authoring mode belongs to the user.** Explicit Blender means Blender; explicit pure code/no Blender means Code. If unspecified or conflicting, ask exactly: "Asset authoring mode: Blender or pure code?" using the harness's real question tool. Do not begin asset creation until resolved.
2. **No silent fallback.** If the selected mode or required simulation/rendering capability is unavailable, report BLOCKED. Never switch mode or invent tools.
3. **Evidence before claims.** Distinguish plans, generated source, executed assets, inspected outputs, tests, and validated results. Do not claim a render, repair, test, or Gauntlet win without evidence.
4. **Two release gates.** Scene-Quality and Engineering-Readiness are separate mandatory gates. Gauntlet must not start until both pass.
5. **Self-repair first.** Reproduce, diagnose, repair, run focused checks, then end-to-end/regression checks. Roll back failed fixes.
6. **Preserve provenance.** Record authoring mode, inputs, tools, source/native project, dependencies, output paths, settings, validation, sizes, hashes, and limitations.
7. **No user-file destruction.** Inspect before changing. Preserve unrelated work and use checkpoints/backups before replacing project assets or installer destinations.

## Multi-agent scene coverage

Before scene construction, create a Scene Domain Coverage Matrix. Consider at least:
- terrain and ground;
- sky, atmosphere, clouds, and horizon;
- water and hydrology;
- vegetation and ecology;
- architecture and structures;
- props and set dressing;
- materials and surfaces;
- lighting and shadows;
- camera and composition;
- physics and simulation;
- animation and motion;
- particles and environmental effects;
- reference/reality audit;
- rendering and engineering QA.

Add any scene-specific domains. Mark each APPLICABLE or NOT_APPLICABLE with a reason.

When the active harness exposes genuine sub-agent orchestration, create **one separate specialist sub-agent for every applicable domain**. For example, ground/terrain and sky/atmosphere must be separate workers. Give each a single bounded scope, the same selected authoring mode, shared coordinate/scale conventions, a non-overlapping output namespace, and the structured report from `skills/physiverse/references/subagent-orchestration.md`.

Do not let multiple workers edit a shared Blender project, scene graph, or source file concurrently. Use isolated files/collections/worktrees and a single integration owner; serialize shared-state edits. A domain specialist cannot waive global readiness gates.

If the harness has no real sub-agent capability, perform distinct sequential domain role passes and report that they were sequential. Never invent or claim parallel workers.

The independent Gauntlet critic must use a fresh context and must not be a candidate builder or coordinator. If genuine isolation is unavailable, disclose that and do not claim a blind win.

## Repository maintenance

- Keep `skills/physiverse/` and `skills/physiverse-prompt/` harness-neutral.
- Keep Claude Code-specific agent definitions in `.claude/agents/`; do not make universal skills depend on Claude-only APIs.
- Update `README.md` when installation, supported paths, tests, or provenance links change.
- Keep the README `PROVENANCE` links valid and relative to the repository.
- Installers must be safe by default: do not overwrite existing user files unless the user passes the explicit force option; back up before force replacement.
- Keep shell and PowerShell installer behavior aligned.
- Run `bash -n install.sh`, `bash tests/test_installers.sh`, `python tests/check_package.py`, and `python -m py_compile skills/physiverse/scripts/verify_artifact_manifest.py` after relevant changes. Run the PowerShell smoke test on Windows or PowerShell Core when available.
- A package smoke test is not a real-model test. Never mark `tests/REAL_MODEL_TEST_PLAN.md` as passed until the target harness/model has actually been tested and evidence recorded.

## Status reporting

State exactly what was changed and which checks ran. Separate automated package checks from actual Blender/render/simulation/model validation. Unknown or unavailable behavior must remain explicitly UNKNOWN/BLOCKED rather than assumed.
