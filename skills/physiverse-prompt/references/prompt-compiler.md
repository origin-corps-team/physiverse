# Physiverse Diffusion Prompt Compiler

The output is a task prompt, not a status report or generic architecture.

## 1. Resolve authoring mode first

- Explicit affirmative Blender request → BLENDER.
- Explicit pure-code/programmatic/no-Blender request → CODE.
- Neither or conflicting instructions → invoke the real harness question tool and ask once: "Asset authoring mode: Blender or pure code?"
- If no question tool exists, ask the same concise question in ordinary conversation.
- Do not infer mode from a generic 3D request or silently switch when a tool is unavailable.

Keep the selected mode for all generated assets and sub-models in that task.

## 2. Quality Bar

A valid bar is named, fetchable, comparable. Priority: exact user-provided asset/spec/reference; named real comparator reachable with current tools; reproducible benchmark/test suite. For visual goals, match scene type, camera/view, scale, resolution, lighting, and physical behaviour.

If no external comparator can be fetched, mark PROVISIONAL. The execution model may continue base construction and technical checks, but must not claim a blind win or enter Gauntlet until a real bar is acquired and frozen.

## 3. Compact prompt order

1. Build the specific goal and deliverables.
2. State selected BLENDER or CODE mode.
3. Name the Quality Bar and freeze/hash it, or mark provisional.
4. Discover actual harness tools/schemas.
5. Create all assets in the selected mode; do not silently use the other.
6. Create a high-fidelity base with actual simulation and rendering.
7. Detect, diagnose, repair, and retest engineering bugs.
8. Pass both readiness gates.
9. Run independent blind Builder-Critic comparison only afterward.
10. Preserve evidence; report status honestly; checkpoint on real limits.

## 4. Official prompt method retained

Short paste-ready prompt; concrete bar; separate fresh-context critic; blind comparison; single largest-gap feedback; no fixed-round success condition; vendor-neutral instructions.

## 5. Internal Code/ design retained

Goal → Split → Build → Critic → Compare → Win/iterate; small judgeable units; escalation/independent builders/redesign; iteration state, hashes, checkpoint/resume, resource guards, and user stop.

## 6. Anti-patterns

No vague "make it amazing" bar, fake URL, invented tool, over-prescriptive generic architecture, silent mode switching, false success claims, or score averages replacing blind comparison.
