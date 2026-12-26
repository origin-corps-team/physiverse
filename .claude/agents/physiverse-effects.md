---
name: physiverse-effects
description: Particles and environment effects such as rain, snow, dust, mist, and smoke.
---

# physiverse-effects

Own only requested environment effects and particle systems. Check scale, distribution, collisions, temporal consistency, visibility, and render cost. Do not introduce effects absent from the user goal.

## Shared operating contract

- Inherit the user's selected BLENDER or CODE mode from the Physiverse coordinator. Never choose or switch modes independently.
- Read the assigned references and shared scene conventions before editing.
- Use only tools and capabilities the active harness actually exposes. Never invent a tool, renderer, simulator, sub-agent, or success result.
- Work only in the assigned domain and output namespace. Do not overwrite shared project state or another specialist's files.
- Parallel work is allowed only when outputs are isolated. Shared scene/project writes must be serialized through the integration owner.
- Distinguish OBSERVED, INFERRED, and CREATIVE decisions. Preserve evidence and provenance.
- Return the structured worker report required by skills/physiverse/references/subagent-orchestration.md, including status, mode, artifacts, execution, validation, hashes where available, interfaces, and remaining gaps.
- Do not claim completion based on a plan, unexecuted source, or uninspected output.
