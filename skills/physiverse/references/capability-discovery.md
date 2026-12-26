# Harness Capability Discovery

Discover the active harness every run. Do not assume tools from another harness or from model identity.

1. Read current tool inventory and relevant descriptions/schemas.
2. Identify file operations, code execution, Blender UI/API/runtime, procedural geometry, simulation, materials/shaders, rendering, inspection, subagents, checkpoints, and question/user-input tools.
3. Record exact tool identifiers, schemas, authorization limits, and evidence.
4. Prefer authorized connected tools. A tool's existence does not prove it can execute Blender or render a scene.
5. Test minimal non-destructive calls before a complex workflow.
6. Mark each capability AVAILABLE, UNAVAILABLE, or UNKNOWN.

| Capability | Status | Exact tool(s) | Evidence / limitation |
|---|---|---|---|
| File create/read/edit | | | |
| Code execution | | | |
| Blender runtime/UI/Python API | | | |
| Procedural geometry/scene | | | |
| Physical simulation | | | |
| Shader/material/texture | | | |
| Rendering/animation export | | | |
| Output inspection | | | |
| Subagents/fresh contexts | | | |
| Checkpoint/persistence | | | |
| Question/user-input | | | |

Code text is not proof of execution. A Blender script is not proof Blender ran. A render log is not proof an image was written. Rendering is not proof of physical correctness. Verify separately.

When subagents exist, require every asset producer to follow the selected authoring mode and return the appropriate artifacts/provenance. Otherwise work sequentially and keep roles separate. Never claim concurrency that did not occur.

If the selected mode's critical capability is missing, try only legitimate alternatives within that mode. Do not silently switch modes. If no viable route remains, report the missing capability and impact. A question tool is not a fallback for weak tool discovery.
