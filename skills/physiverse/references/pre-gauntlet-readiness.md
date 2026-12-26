# Pre-Gauntlet Readiness

Two independent tracks must pass before Gauntlet.

## Track A — Heavy Hyperreality Base

Build the strongest feasible scene from evidence: complete geometry/materials/cameras/lights/interactions; appropriate high-fidelity physical simulation; adaptive resolution where needed; coherent detail/material response/temporal continuity; repeatable renders and checkpointed baseline. Never substitute a cheap placeholder. At a real limit, checkpoint and mark incomplete.

## Track B — Working skill workflow

This is skill orchestration, not a mandate to build a standalone Physiverse app, renderer, or physics engine. Use tools exposed by the active harness to integrate reference ingestion, code authoring, scene assembly, simulation invocation, real renderer invocation, artifact export/inspection, configuration, logging, diagnostics, checkpoints, and tests.

Representative path:

reference/parameters → code-generated 3D scene → actual simulation → actual code-capable rendering → inspectable output.

Evidence includes executed tool/command result, source paths, output path, successful reopen/inspection, and hashes. A mock, code-only draft, or log line is insufficient.

## Engineering self-repair

Run available static checks, unit tests, and full representative workflow. Detect/reproduce failures, diagnose root causes, repair, rerun focused/dependent/end-to-end/regression checks, rollback failed repairs to known-good checkpoints, and record remaining defects. Never suppress errors or weaken tests. Pause at resource limits/user stop.

## Mandatory gates

**Scene-Quality:** Actual Scene Reality faithful; Physical Validity/stability/convergence pass; Hyperreality reaches configured target without violating evidence or physics.

**Engineering-Readiness:** orchestration works in current harness; scene→simulation→render→artifact succeeds; all assets trace to code; self-repair/regressions checked; no release-blocking defect remains; evidence/configuration/baseline checkpointed.

Gauntlet starts only when both pass. Otherwise remain BASE_BUILD or ENGINEERING_BRINGUP. Hard limit = PAUSED/INCOMPLETE, never READY_FOR_GAUNTLET.
