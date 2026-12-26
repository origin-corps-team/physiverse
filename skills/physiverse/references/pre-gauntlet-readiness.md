# Pre-Gauntlet Readiness

Two independent tracks must pass before Gauntlet. The user's selected authoring mode (BLENDER or CODE) applies across both tracks and every sub-model/specialist.

## Track A — Heavy Hyperreality Base

Build the strongest feasible scene from evidence: complete geometry/materials/cameras/lights/interactions; appropriate high-fidelity physical simulation; adaptive resolution where needed; coherent detail/material response/temporal continuity; repeatable renders and checkpointed baseline. Use the selected mode consistently:
- BLENDER: build inside Blender using actual Blender-native capabilities.
- CODE: create all deliverable scene assets from source code without Blender.

Never substitute a cheap placeholder. At a real limit, checkpoint and mark incomplete.

## Track B — Working skill workflow

This is skill orchestration, not a mandate to build a standalone Physiverse app, renderer, or physics engine. Use tools exposed by the active harness to integrate reference ingestion, selected-mode scene creation, simulation invocation, real renderer invocation, artifact export/inspection, configuration, logging, diagnostics, checkpoints, and tests.

Representative path:

reference/parameters → selected-mode scene/assets → actual simulation → actual rendering → inspectable output.

Evidence includes executed tool/command result, source files or native Blender project/operation evidence as appropriate, output path, successful reopen/inspection, and hashes. A mock, unexecuted draft, or log line is insufficient.

## Domain-specialist coverage

Before passing readiness, maintain a Scene Domain Coverage Matrix. Assign one dedicated sub-agent to each applicable scene domain when the harness supports genuine sub-agents; otherwise perform clearly labelled sequential role passes. Consider at least terrain/ground, sky/atmosphere, water, vegetation, structures, props, materials, lighting, camera, physics, animation, environment effects, reference/reality audit, and render/engineering QA. Add scene-specific domains as needed.

Each applicable domain requires a specialist report with inspected artifact/evidence, inherited authoring mode, output/provenance, validation, interfaces, and remaining gaps. Each not-applicable domain requires a reason. No applicable domain may disappear from the matrix. Avoid concurrent writes to shared scene files; the coordinator owns integration. A fake or unavailable sub-agent does not count as coverage.

## Engineering self-repair

Run available static checks, unit tests, and full representative workflow. Detect/reproduce failures, diagnose root causes, repair, rerun focused/dependent/end-to-end/regression checks, rollback failed repairs to known-good checkpoints, and record remaining defects. Never suppress errors or weaken tests. Pause at resource limits/user stop.

## Mandatory gates

**Scene-Quality:** Actual Scene Reality faithful; Physical Validity/stability/convergence pass; Hyperreality reaches configured target without violating evidence or physics.

**Engineering-Readiness:** orchestration works in current harness; selected-mode scene→simulation→render→artifact succeeds; all assets have mode-appropriate source/project provenance; all applicable scene domains have specialist reports; self-repair/regressions checked; no release-blocking defect remains; evidence/configuration/baseline checkpointed.

Gauntlet starts only when both pass. Otherwise remain BASE_BUILD or ENGINEERING_BRINGUP. Hard limit = PAUSED/INCOMPLETE, never READY_FOR_GAUNTLET.
