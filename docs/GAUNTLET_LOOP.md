# Physiverse Gauntlet Loop

**Status:** workflow specification  
**Purpose:** iteratively improve a 3D scene or simulation against a frozen, independently evaluated quality bar

## 1. Core rule

The Gauntlet Loop is a Builder–Critic process. The builder creates or improves a candidate; a separate critic evaluates it against the frozen reference and acceptance criteria. The builder must not grade its own work.

For Physiverse, the relevant reference is the **Dual Reality Quality Bar**:

- fidelity to the actual reference scene;
- physical validity as a mandatory gate;
- hyperreal detail and visual coherence within the limits imposed by evidence and physics.

The critic should receive the reference, candidate artifacts, and evaluation instructions—not the builder's persuasive explanation of why its output should pass. This reduces self-evaluation bias.

## 2. Pre-Gauntlet stage: heavy base build

The Gauntlet is a refinement loop, not the mechanism for creating the first acceptable-quality draft. Before its first round, Physiverse must complete a dedicated **Heavy Hyperreality Base Build**.

During this stage, Physiverse:

- builds the full 3D scene at high fidelity from the frozen reference package;
- performs heavy physical simulation from the outset, rather than starting with a low-resolution final candidate;
- uses adaptively refined geometry, particles, mesh elements, or other solver representations wherever the relevant physical detail requires them;
- improves materials, lighting, geometry, interactions, and temporal coherence until the base reaches the configured hyperreal quality target;
- checks scene fidelity, physical validity, numerical stability, and required convergence;
- saves the strongest valid base as a reproducible baseline.

### Gauntlet entry gate

The loop may start only after the base itself passes all of these conditions:

1. **Actual Scene Reality:** the base meets the configured reference-fidelity threshold.
2. **Physical validity:** mandatory physical, stability, and convergence checks pass.
3. **Hyperreality:** the base reaches the configured hyperreality quality threshold; a merely plausible or unfinished draft is insufficient.
4. **Baseline integrity:** critical defects are resolved, assumptions are documented, and artifacts/configuration are checkpointed.

A one-time baseline gate check is allowed, but it is not a Gauntlet iteration. If the base fails any condition, remain in the heavy-build stage and improve or re-simulate it. Never start the loop by lowering the entry threshold.

If resource or safety limits prevent completion, checkpoint the best valid base and pause with status **base build incomplete**. The loop remains blocked until the entry gate is actually passed. User stop requests always take precedence.

## Engineering bring-up before Gauntlet

The heavy base-build and the engineering foundation are complementary prerequisites. A hyperreal-looking base is not sufficient if the software cannot reliably simulate and render it. Likewise, working software is not sufficient if the base scene has not reached the required quality bar.

Before the first Gauntlet round, Physiverse must complete the full working scaffolding and integration needed to run its intended workflow. At minimum, the representative path must work end to end:

**reference/assets → 3D scene construction → physical simulation → rendering → valid output artifact**

This includes working interfaces, orchestration, configuration, logging, diagnostics, checkpoints, and automated test fixtures. The rendering path must produce a real, inspectable result; a stub, mock, placeholder, or documentation-only component does not count as working.

### Automatic bug-finding and self-repair (separate from Gauntlet)

During bring-up, Physiverse must actively test its own components and the integrated workflow. When a bug is found, it should detect and reproduce it, localize the fault, diagnose the cause, implement a targeted fix, and rerun focused tests plus end-to-end/regression tests. It should retain a fix only when evidence shows the problem is resolved without breaking previously working behaviour. Failed repairs should be rolled back to a known-good checkpoint before another attempt.

This process is engineering validation and defect repair—not the Gauntlet's independent creative-quality comparison. Do not route ordinary implementation bugs into the Gauntlet as if they were artistic quality gaps. Conversely, do not use self-repair as a reason to lower the Hyperreality Quality Bar.

### Final pre-Gauntlet readiness checklist

All conditions below are mandatory:

1. The base scene passes Actual Scene Reality, Physical Validity, and Hyperreality quality thresholds.
2. All required scaffolding is implemented and integrated, not left as stubs or placeholders.
3. The full scene-to-simulation-to-render-to-output path executes successfully.
4. Automatic bug detection and repair checks have run; there are no unresolved release-blocking defects.
5. Focused tests, end-to-end tests, and regression tests pass.
6. The base scene, working system configuration, test evidence, and run manifest are checkpointed.

If any item fails, remain in base-build or engineering bring-up, fix the issue, and retest. The Gauntlet remains blocked. If a resource limit or user stop prevents completion, checkpoint and mark the run incomplete rather than pretending the system is ready.

Once every condition passes, freeze both the hyperreal-ready scene and the working software foundation as the Gauntlet starting baseline. The subsequent Builder–Critic rounds focus on independent quality improvements and must not discard the baseline for a weaker candidate.

## 3. Run lifecycle

### Phase 1 — Goal

Write a precise goal and define the deliverables. Identify what must remain invariant, what may change, and what constitutes an acceptable result.

### Phase 2 — Freeze the bar

Acquire the scene reference package and acceptance tests. Record its version and cryptographic hashes. Freeze the evaluation criteria for the run. A bar may change only through an explicit new version.

### Phase 3 — Split

Break the goal into testable units, for example:

- scene geometry and object relationships;
- material and lighting reconstruction;
- cloth or deformable-body behaviour;
- contact and collision behaviour;
- camera views and final rendering;
- integration and regression tests.

Each unit should declare dependencies, inputs, outputs, and its own acceptance checks.

### Phase 4 — Build

A builder creates the candidate scene, simulation, or correction. The run record captures the artifact, tool/model versions, configuration, assumptions, and relevant logs.

Multiple builders or strategies may be used when useful. Their candidates must be evaluated against the same frozen bar.

### Phase 5 — Blind Critic

A fresh-context critic independently evaluates the candidate. It should:

- compare the candidate directly with the frozen reference;
- run or inspect the declared physical and regression tests;
- score each criterion and state confidence;
- distinguish observed failure from uncertain evidence;
- identify regressions and provide specific corrective actions.

The critic must not simply accept the builder's self-reported score.

### Phase 6 — Compare

Compare the candidate with the current best candidate and the frozen reference. Preserve criterion-level results, not just the aggregate score. A candidate that improves appearance but breaks physics or scene fidelity is not a win.

### Phase 7 — Win or iterate

Accept the candidate only when all mandatory gates pass and the configured quality target is met. Otherwise, turn the critic's findings into the next build task and repeat.

If an iteration ties or regresses, retain the best known candidate and record why the new attempt did not improve it. Do not overwrite a better checkpoint with a worse result.

### Phase 8 — Final integration gauntlet

After individual units pass, evaluate the integrated scene as a whole. Re-run cross-component tests because individually successful geometry, materials, simulation, and rendering can still fail when combined.

## 4. Physiverse-specific test families

### Scene fidelity

- geometry, scale, proportions, silhouette, and object placement;
- camera alignment, occlusion, and composition;
- material and lighting agreement with available evidence;
- identity and continuity of scene elements.

### Physics

- appropriate material model and parameterization;
- constraints, initial conditions, and unit consistency;
- collision and self-collision behaviour;
- stability under the selected timestep and solver settings;
- resolution refinement or convergence checks;
- reproducible probes for the phenomena that matter to the scene.

### Hyperreal quality

- added detail is coherent and does not contradict evidence;
- surfaces, lighting, and motion remain temporally consistent;
- secondary effects are plausible under the selected physical model;
- close-up detail is supported by adequate geometry and simulation resolution.

### Integration and regression

- no previously passing criterion regresses without an explicit accepted trade-off;
- scene, simulation, and rendering use consistent transforms and units;
- the final output can be recreated from the recorded inputs and configuration.

## 5. Iteration strategy

Escalate based on the failure, rather than blindly repeating the same attempt:

1. **Targeted correction:** fix a clearly identified local defect.
2. **Alternative approach:** change the parameterization, representation, or solver/model choice when local fixes plateau.
3. **Independent candidate:** ask a different builder or strategy to solve the same unit.
4. **Deconstruction and redesign:** revisit assumptions and rebuild the failing unit when repeated attempts show that the current approach is unsuitable.

Keep the failure history. Do not erase earlier results just because a later attempt looks better.

## 6. Modes and run limits

A run profile may configure its strictness, required critic evidence, score thresholds, maximum rounds, time budget, and cost budget. More demanding profiles should increase verification depth and evidence requirements.

No mode should imply uncontrolled infinite execution. When a limit is reached, pause at a safe checkpoint, summarize the unresolved gaps, and allow the user to stop, revise the budget, or resume. A user stop request takes precedence.

## 7. Checkpoint and audit record

Persist enough information to resume and audit a run:

- run ID, goal, profile, and current phase;
- frozen reference identifiers and hashes;
- per-round builder outputs and configuration;
- critic results, confidence, evidence, and issue list;
- candidate comparisons and current best artifact;
- test logs, regressions, and unresolved uncertainty;
- round count, elapsed time, resource usage, and stop reason.

A proposed directory layout is:

```text
.gauntlet/
  runs/
    <run-id>/
      config.json
      state.json
      reference/
        manifest.json
      rounds/
        001/
          builder-output/
          critic-report.json
          comparison.json
      checkpoints/
      final/
        result.json
```

Checkpoint writes should be validated before the run is allowed to rely on them. A resumed run must verify that its reference and configuration still match the recorded hashes.

## 8. Acceptance and stop conditions

A successful run requires:

- actual-scene fidelity gate passed;
- physical-validity gate passed;
- configured hyperreality target achieved;
- integration and regression checks passed;
- final artifacts and run record saved.

Pause or stop when the configured resource limit is reached, progress has stalled, evidence is invalid, or the user requests a stop. Suspiciously perfect scores, missing evidence, and repeated identical scores should trigger review—not automatic acceptance.

## 9. Honest implementation status

This file specifies the intended workflow. It does not claim that the repository currently contains a functioning multi-agent builder, fresh-context critic, physics test harness, checkpoint manager, or automated Gauntlet runtime. Those are implementation tasks. Each capability should be marked supported only after executable tests demonstrate it.


## 10. Portable skill and prompt-compiler boundary

Physiverse implements this workflow as an Agent Skill that orchestrates real capabilities exposed by the active harness. It does not require a standalone engine or hardcode vendor-specific calls.

A companion `physiverse-prompt` skill creates one paste-ready **Physiverse Diffusion Prompt**. It merges the official prompt-oriented method—named, fetchable, comparable bar; fresh blind critic; direct comparison; largest-gap feedback—with internal Code/ ideas: Goal → Split → Build → Critic → Compare → Win/iterate, escalation, state, checkpoints/resume, and resource safeguards. Prompt creation does not imply prompt execution.

## 11. User-selected authoring mode

The Gauntlet comparison is authoring-mode neutral. The user's chosen mode applies to every builder, sub-model, and asset worker throughout the run.

- **BLENDER:** candidate assets are created inside Blender; inspect the native project and real rendered outputs.
- **CODE:** candidate assets are generated from source code without Blender or .blend files.
- **UNSPECIFIED before asset creation:** ask once through the real harness question tool, "Asset authoring mode: Blender or pure code?" If that tool is unavailable, ask this one concise question in ordinary conversation.

Do not silently switch modes when a tool is missing. A requested-mode capability failure is BLOCKED, not permission to use the other mode. Keep provenance sufficient to reproduce or audit each candidate. The scene-quality and engineering-readiness gates remain mandatory.

## 12. Emergency user-input policy

The authoring-mode question is a required clarification when mode is unspecified. Other questions should be avoided unless a genuinely user-only manual action remains after available tools and alternatives are exhausted. Never ask for secrets. If no suitable interaction mechanism exists, checkpoint and report BLOCKED.
