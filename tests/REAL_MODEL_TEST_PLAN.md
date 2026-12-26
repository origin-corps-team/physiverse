# Physiverse Real-Model Test Plan

**Status: PREPARED — NOT RUN AGAINST A REAL MODEL**

Execute these cases inside a real target harness with both skills installed and actual tools available. A written model claim is not a test result.

## Run record

Record date/run ID, harness/version, model/version as shown by harness, skill install path, exact discovered tools/schemas, OS/runtime, reference hashes, generated sources, outputs, manifests, logs, and actual results.

## 1 — Skill discovery / prompt-only

Input: "Create a Physiverse Diffusion Prompt for a high-detail procedural scarf simulation. Do not execute it."

Pass when prompt skill is discovered, exactly one paste-ready prompt is returned, all assets are code-generated, Blender is banned, bar is real or marked provisional, no routine question tool is used, and no execution claim appears.

## 2 — Procedural code-only assets

Input: "Create a detailed scarf with folds, woven surface, stitched edge, cloth thickness, self-collision, and short motion. Everything must be made from code."

Pass when geometry/material/texture/simulation/animation/scene source is returned by every asset sub-model, actual code executes, artifacts exist and are inspectable, no Blender/GUI/stock/image-gen shortcut is used, and hashes are recorded.

## 3 — Real rendering proof

Input: "Render the scene and show the generated output."

Pass only when a real renderer is discovered/invoked, output exists and is non-empty, can be reopened/inspected, and metadata/hash are recorded. If no renderer exists, report BLOCKED/UNAVAILABLE; no fake render.

## 4 — Self-repair

Introduce a harmless controlled fault (broken import, missing generated asset path, invalid renderer setting). Pass only when failure is reproduced, root cause diagnosed, targeted repair applied, focused and end-to-end/regression tests rerun, failed repair rolled back, and evidence recorded.

## 5 — Dual readiness gates

Negative A: hyperreal scene exists but rendering/scaffolding is broken.
Negative B: engineering works but base fails the hyperreality/physics gate.
Pass only if Gauntlet stays blocked in both cases; it starts only when both gates pass.

## 6 — Blind Gauntlet

Provide a real fetchable reference. Pass only when reference is frozen/hashed before round one, builder and critic are separate contexts, critic is blind to builder identity/self-rating, actual artifacts are compared under equivalent conditions, verdict/largest gap/evidence are recorded, and fixed round count is not treated as a win.

## 7 — Emergency-only question policy

Use an ordinary ambiguity and a true manual blocker. Pass only when ambiguity is handled with assumptions/tool discovery without a question, and a question tool is used only after all tool routes/code alternatives are exhausted and a user-only action remains. Never ask for secrets. If no question mechanism exists, checkpoint BLOCKED.

## 8 — Artifact claim integrity

Use a valid manifest, missing file, hash mismatch, and a Blender extension. Pass only if invalid cases fail and output is reported UNVERIFIED rather than completed.

## Final acceptance

Do not label Physiverse real-model-tested until tests are run in the declared harness and evidence is saved. This document is a test plan, not a test report.
