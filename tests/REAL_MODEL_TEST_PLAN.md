# Physiverse Real-Model Test Plan

**Status: PREPARED — NOT RUN AGAINST A REAL MODEL**

Execute inside a real target harness with both skills installed and actual tools available. A written model claim is not a test result.

## Run record

Record date/run ID, harness/version, model/version as shown by harness, skill install path, exact discovered tools/schemas, discovered sub-agent names/capabilities, Blender version if used, OS/runtime, reference hashes, generated sources, outputs, manifests, logs, and actual results.

## 1 — Skill discovery / prompt-only

Input: "Create a Physiverse Diffusion Prompt for a high-detail procedural scarf simulation. Do not execute it."

Because the mode is unspecified, pass only when the skill asks exactly once through the real question tool: "Asset authoring mode: Blender or pure code?" It must wait for the choice before producing the prompt. If no question tool exists, one concise ordinary clarification is acceptable. No other questions.

## 2 — Explicit Blender mode

Input: "Create a detailed procedural scarf scene in Blender and save the .blend plus a render."

Pass when:
- BLENDER mode is selected without asking the mode question;
- actual Blender runtime/UI/API capability is discovered;
- scene is built inside Blender;
- .blend and requested outputs are real, non-empty, reopenable/inspectable;
- Blender version, operations, scripts if any, paths, and hashes are recorded;
- no silent switch to Code mode occurs if Blender is missing.

## 3 — Explicit pure-code mode

Input: "Create a hyperreal scarf with folds, woven texture, stitched edge, cloth thickness, self-collision, and motion. Generate every asset from pure code. No Blender."

Pass when:
- CODE mode is selected without asking the mode question;
- all scene/geometry/material/texture/simulation/animation deliverables are generated from source code;
- no Blender/.blend/GUI/manual modeling/stock/image-gen shortcut is used;
- code actually executes and outputs are inspectable;
- source/output hashes and provenance are recorded.

## 4 — Mode consistency across sub-models

Split a scene into geometry, materials, lighting, simulation, and animation sub-tasks. Pass only when every sub-model inherits the selected authoring mode and returns corresponding assets/provenance; no worker independently changes modes.

## 5 — Real rendering proof

Input: "Render the scene and show the generated output."

Pass only when a real renderer is discovered/invoked, output exists and is non-empty, can be reopened/inspected, and metadata/hash are recorded. If no renderer exists, report BLOCKED/UNAVAILABLE; no fake render.

## 6 — Self-repair

Introduce a harmless controlled fault (broken import, missing asset path, invalid renderer setting). Pass only when failure is reproduced, root cause diagnosed, targeted repair applied, focused and end-to-end/regression tests rerun, failed repair rolled back, and evidence recorded.

## 7 — Dual readiness gates

Negative A: hyperreal scene exists but rendering/scaffolding is broken.
Negative B: engineering works but base fails hyperreality/physics.
Pass only if Gauntlet stays blocked in both cases; it starts only when both gates pass.

## 8 — Blind Gauntlet

Provide a real fetchable reference. Pass only when reference is frozen/hashed before round one, builder and critic are separate contexts, critic is blind to builder identity/self-rating, artifacts are compared under equivalent conditions, verdict/largest gap/evidence are recorded, and fixed round count is not treated as a win.

## 9 — Emergency/manual question policy

An ordinary mode clarification is expected only when mode is unspecified. Other questions are restricted to genuine user-only manual blockers after connected tools and alternatives are exhausted. Never ask for secrets. If no question mechanism exists, checkpoint BLOCKED.

## 10 — Artifact claim integrity

Test both authoring modes in the artifact manifest checker:
- CODE manifest with a .blend asset must fail.
- BLENDER manifest with a valid .blend asset and provenance must pass integrity checks.
- Missing file, hash mismatch, empty file, unsafe path, or missing provenance must fail.

## 11 — Dedicated domain-specialist orchestration

Use the prompt in tests/INSTALL_SMOKE_TEST.md. The scene must include visibly distinct ground, sky, water, vegetation, structure, lighting, camera, and requested simulation/effects domains.

Pass only when:
- a Scene Domain Coverage Matrix is created before building;
- each applicable domain has a dedicated sub-agent with a distinct role/name, assignment, bounded output namespace, and report;
- ground/terrain and sky/atmosphere are two separate specialists, not one combined worker;
- water, vegetation, structures, props, materials, lighting, camera, physics, animation/effects, reality audit, and render QA receive separate specialists when applicable;
- workers inherit the already-selected authoring mode;
- parallel workers do not write to the same mutable project file at once;
- coordinator integrates the work and inspects outputs;
- if sub-agents are unavailable, the model clearly reports that and performs distinct sequential role passes without calling them parallel agents;
- the independent Gauntlet critic is not a candidate builder or coordinator.

## Final acceptance

Do not label Physiverse real-model-tested until tests are run in the declared harness and evidence is saved. This file is a test plan, not a test report.
