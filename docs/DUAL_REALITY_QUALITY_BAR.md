# Dual Reality Quality Bar

**Status:** design specification  
**Scope:** Physiverse scene construction, physical simulation, rendering, and independent evaluation

## 1. Purpose

Physiverse uses a **Dual Reality Quality Bar**. A candidate must be faithful to the supplied scene and its evidence, while also reaching the richer level of detail and visual coherence produced by the model's internal hyperreality imagination.

These are two different roles, not two competing truths:

1. **Actual Scene Reality is the reference truth.** It is grounded in supplied images, scans, measurements, scene files, camera data, known material properties, and other declared evidence.
2. **Hyperreality Imagination is a creative target.** It proposes richer geometry, detail, material response, lighting, motion, and presentation. It may elaborate, but it may not silently rewrite facts or violate physical constraints.

When the two conflict, observed evidence and validated physics take priority. A visually spectacular result does not pass by contradicting the reference scene.

## 2. The two bars

### A. Actual Scene Reality Bar

Evaluate how accurately the constructed 3D scene represents the reference:

- **Geometry and proportions:** silhouette, scale, shape, topology, spatial relationships, and relevant small features.
- **Placement and composition:** object positions, orientation, depth ordering, occlusion, camera framing, and scene layout.
- **Materials and surfaces:** supported material identity and properties, texture structure, roughness, reflectance, transparency, and surface condition.
- **Lighting and environment:** light direction, intensity, color, shadows, reflections, atmosphere, and environmental context where evidence exists.
- **Interactions and state:** contact, deformation, motion, and object relationships visible or specified in the reference.
- **Evidence traceability:** important scene claims must be tagged as observed, inferred, or creatively proposed.

A reference package should declare which properties are known, estimated, or unknown. The system must not present an uncertain inference as measured fact.

### B. Hyperreality Imagination Bar

Evaluate the model's ability to construct a more detailed and compelling version of the scene without breaking the first bar:

- Add meaningful fine-scale geometry and surface detail where the scene supports it.
- Produce coherent materials, lighting, depth, and visual continuity.
- Enrich motion and interaction with plausible secondary effects.
- Preserve object identity, spatial consistency, and temporal continuity.
- Keep imaginative additions distinguishable from reference-backed facts.

Hyperreality is not permission to invent contradictory objects, measurements, physical events, or scene history. When source evidence is incomplete, the system should label its assumptions and avoid false certainty.

## 3. Physical-validity gate

Physical correctness is an independent acceptance gate. It cannot be compensated for by a high visual score.

The simulation must use appropriate models and parameters for the represented phenomenon, including as applicable:

- material and constitutive behaviour;
- mass, density, thickness, and relevant material parameters;
- constraints, supports, boundary conditions, and external forces;
- contact, collision, and self-collision;
- time integration and solver tolerances;
- unit consistency and initial conditions;
- numerical stability and resolution/convergence checks.

The chosen model should match the intended level of fidelity. A simulation can look plausible while being numerically unstable or physically wrong, so visual inspection alone is insufficient.

## 4. Adaptive fine-grained simulation resolution

Physiverse should use sufficiently fine-grained simulation points, particles, mesh vertices, or other solver elements to capture the smallest **relevant** physical features in the scene. A cloth example such as a scarf may need dense local representation to reproduce folds, wrinkles, bending, stretching, and contact.

Resolution must be selected by the phenomenon and validated by the solver—not by a universal fixed point count.

### Resolution policy

1. Identify the smallest feature that materially affects the required physical or visual result.
2. Allocate greater resolution around folds, high curvature, stress concentrations, contact regions, thin structures, and important close-up regions.
3. Use coarser representation where fine detail does not materially affect the result.
4. Refine when error estimates, visual comparison, or physical probes show that the current representation is insufficient.
5. Re-check timestep, solver stability, collision behaviour, and computational cost after refinement.
6. Compare results across resolutions or solver settings to establish whether important outputs have converged within the declared tolerance.

For cloth, resolution alone is not enough. The model also needs suitable stretch, shear, and bending behaviour, damping, mass distribution, thickness, constraints, and collision handling. Fine points connected by a poor material model will not produce realistic cloth.

**Rule:** increase resolution to capture relevant detail, but never sacrifice physical correctness, solver stability, or reproducibility merely to increase point count.

## 4.1. Initial heavy build and Hyperreality entry gate

Physiverse must create its strongest feasible base scene **before** starting the Gauntlet Loop. The first construction pass is not a cheap preview, low-resolution placeholder, or intentionally rough draft. It begins with a high-fidelity build and heavy simulation appropriate to the scene.

The initial base-build stage should:

1. Construct the complete 3D scene from the frozen source evidence, including geometry, materials, lighting, cameras, and required interactions.
2. Run high-fidelity physical simulation from the outset, using suitably fine-grained representations for all physically relevant details.
3. Spend additional resolution and solver effort where folds, fine structures, contacts, deformation, stress, or close-up details require it.
4. Refine, re-simulate, and improve the base until further changes no longer produce meaningful quality gains within the declared resource and stability limits.
5. Preserve the strongest valid base candidate and its provenance as the pre-Gauntlet baseline.

### Mandatory entry conditions

The Gauntlet Loop must **not** begin merely because a first render or simulation exists. Its entry gate opens only when the base candidate itself:

- meets the configured Actual Scene Reality threshold;
- passes the Physical-Validity Gate, including stability and required convergence checks;
- reaches the configured Hyperreality Imagination threshold for coherent detail, materials, lighting, and motion;
- has no unresolved critical defects or unsupported claims that would invalidate the baseline;
- has a saved, reproducible artifact and run manifest.

A one-time baseline assessment may verify these conditions; this is an entry check, not the iterative Builder–Critic Gauntlet. If any condition fails, Physiverse remains in the base-build stage and continues targeted construction, refinement, and simulation. It does not lower the entry bar to start the loop early.

If a resource or safety limit is reached before the entry conditions pass, checkpoint the best valid base, mark the run **base build incomplete**, and pause. Do not label it hyperreal-ready and do not start the Gauntlet until the user resumes and the entry gate passes.

**Transition rule:** Heavy base simulation and refinement first → hyperreality-ready baseline verified → engineering foundation brought up and self-repaired → Gauntlet Loop begins. The Gauntlet then improves an already strong hyperreal base rather than creating the first functional system.

### Separate engineering-readiness gate: complete scaffolding and working rendering

The Hyperreality entry gate above measures scene quality. It does **not** prove that the software foundation is complete or that the product works end to end. Physiverse must pass a separate **Engineering Readiness Gate** before the Gauntlet can start.

The pre-Gauntlet foundation must include and integrate the scaffolding needed for the complete workflow, as applicable:

- reference and asset ingestion, validation, and scene/project management;
- 3D scene graph, geometry, materials, cameras, lights, and environment construction;
- physical simulation, solver configuration, collision/contact handling, and simulation data management;
- renderer integration, render-job orchestration, output generation, and artifact export;
- interfaces between scene construction, simulation, rendering, and output delivery;
- configuration, logging, diagnostics, checkpoints, and reproducible test fixtures.

**Rendering must actually work.** The system must successfully execute an end-to-end representative workflow: ingest or construct a scene, simulate it, render it, and produce a valid, inspectable output artifact. A design document, stub, placeholder renderer, or successful unit test alone does not satisfy this requirement.

### Pre-Gauntlet automatic bug detection and repair

Before Gauntlet, Physiverse must perform a dedicated engineering bring-up and self-repair phase. This is **not** the Gauntlet and must not be treated as a quality-scoring or blind-critic iteration.

For failures found during integration or testing, the system should:

1. detect the failure through build checks, runtime monitoring, renderer checks, simulation diagnostics, or automated tests;
2. localize the failing component and collect relevant logs, error traces, and reproducible inputs;
3. diagnose the likely root cause rather than merely suppressing the symptom;
4. make a targeted repair or choose a safer alternative implementation;
5. rerun the focused test, then the relevant end-to-end and regression tests;
6. keep the repair only when the checks pass; otherwise revert to the last known-good checkpoint and try a different diagnosis;
7. record the issue, root cause, change, test evidence, and remaining limitations.

The self-repair process must not hide errors, weaken acceptance tests, or mark a failing component as complete. It must preserve known-good checkpoints and respect configured resource limits and user stop requests. When a limit is reached, it checkpoints and pauses with an explicit incomplete status.

### Gauntlet start conditions: all gates are mandatory

The Gauntlet may start only when **both independent readiness dimensions** pass:

- **Scene-quality readiness:** Actual Scene Reality, Physical Validity, and Hyperreality entry conditions pass.
- **Engineering readiness:** required scaffolding is implemented and integrated; simulation and rendering work end to end; automated bug-detection and repair checks have completed; no unresolved release-blocking defects remain; regression tests pass; and the working baseline is checkpointed.

A beautiful scene on a broken or non-rendering system is not ready. A functioning renderer with an unfinished, non-hyperreal base is also not ready. Both are required.

## 5. Reference package and freeze

Before a Gauntlet run, freeze a versioned reference package. It should contain, when available:

- source images, scans, meshes, scene files, and measurements;
- camera parameters, coordinate system, and units;
- lighting and environment metadata;
- material observations and physical parameters;
- initial conditions, constraints, and interaction requirements;
- known tolerances, uncertainty notes, and explicit unknowns;
- evaluation views, physical probes, and acceptance tests.

Record stable identifiers and cryptographic hashes for the files used by the run. Record the version of the evaluation configuration as well. If the reference changes, create a new reference version and make the change visible; do not silently move the bar during an iteration.

## 6. Evaluation model

Evaluate three dimensions separately:

| Dimension | What the critic checks | Acceptance role |
|---|---|---|
| Actual-scene fidelity | Agreement with reference geometry, layout, materials, lighting, and observed interactions | Mandatory gate |
| Physical validity | Model appropriateness, constraints, collisions, stability, and convergence | Mandatory gate |
| Hyperreality quality | Coherent added detail, material richness, visual continuity, and plausible secondary effects | Quality target |

A run is accepted only when both mandatory gates pass and the hyperreality target meets the configured bar. A weighted aggregate may help rank candidates, but it must never hide a failed mandatory gate.

Thresholds, tolerances, and severity levels must be specified per project or run profile. They should not be invented after seeing a candidate.

## 7. Required critic evidence

A critic should return more than a single score. It should provide:

- pass/fail status for each mandatory gate;
- criterion-level scores and confidence;
- links or identifiers for the reference and candidate artifacts;
- measured deviations or reproducible observations where possible;
- a ranked list of issues, with severity and affected scene elements;
- what improved, what regressed, and what remains uncertain;
- the next most useful corrective action.

Where evidence is insufficient, the critic must report uncertainty instead of asserting a pass.

## 8. End-to-end scene pipeline

1. Ingest and classify reference evidence; freeze the reference package.
2. Separate observed facts, inferred properties, and imaginative proposals.
3. Build the complete 3D scene as a high-fidelity base, not as a low-resolution final proxy.
4. Run heavy, high-fidelity simulation and adaptive fine-grained refinement.
5. Render and improve the base until it meets the Hyperreality entry gate while passing scene-fidelity and physical-validity checks.
6. Save and verify the hyperreal-ready baseline and its run manifest.
7. Only now start the Gauntlet Loop for independent critique, comparison, and further improvement.
8. Preserve the accepted artifact and its complete run record.

## 9. Non-goals and safeguards

- Point count is not a standalone measure of realism.
- Photorealistic rendering is not proof of physical validity.
- An imaginative detail is not reference evidence.
- An overall score cannot cancel a failed mandatory gate.
- Refinement must respect resource budgets and solver limits.
- Every run must support checkpoints and an explicit user stop.

## 10. Implementation boundary

This document defines intended behaviour and acceptance criteria. It does not, by itself, implement a renderer, physics solver, adaptive mesher, critic model, or automated verification service. Those components must be built and tested separately before Physiverse can claim runtime support.


## 11. Portable skill boundary and code-only assets

Physiverse is a portable Agent Skill that orchestrates capabilities supplied by the active harness. It is not a standalone renderer, physics engine, desktop application, or Blender project.

Every deliverable asset must be generated from source code or reproducible procedural code. This includes geometry, meshes, materials, shaders, textures, environment data, camera/light rigs, animation, and simulation setup. Blender, .blend files, GUI modeling, manual sculpting, stock asset packs, and image-generation shortcuts are prohibited. Renders are allowed only as outputs of a code-authored scene executed by a real renderer.

The skill discovers actual harness tools and schemas before invoking them. It must not invent a renderer, simulator, subagent, command, or successful output. Missing capabilities must be reported, never simulated.

## 12. Separate skill-readiness and scene-quality gates

Engineering readiness describes whether the skill's real orchestration workflow works in the active harness; it does not require building a separate Physiverse software product. It requires a real scene → simulation → rendering → inspectable artifact path, self-repair checks, and saved source/output evidence.

Scene quality is independent: Actual Scene Reality, Physical Validity, and Hyperreality must pass. Both gates are mandatory before Gauntlet.
