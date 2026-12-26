# Harness Capability Discovery

Discover the active harness every run. Do not assume tools from another harness or from model identity.

1. Read current tool inventory and relevant descriptions/schemas.
2. Identify file operations, code execution, geometry, simulation, materials/shaders, rendering, inspection, subagents, checkpoints, and user-input.
3. Record exact tool identifiers, schemas, authorization limits, and evidence.
4. Prefer authorized connected tools; check for code-only alternatives if a capability is missing.
5. Test a minimal non-destructive call before a complex workflow.
6. Mark each capability AVAILABLE, UNAVAILABLE, or UNKNOWN.

| Capability | Status | Exact tool(s) | Evidence / limitation |
|---|---|---|---|
| File create/read/edit | | | |
| Code execution | | | |
| Procedural geometry/scene | | | |
| Physical simulation | | | |
| Shader/material/texture | | | |
| Rendering/animation export | | | |
| Output inspection | | | |
| Subagents/fresh contexts | | | |
| Checkpoint/persistence | | | |
| User-input/question | | | |

Code text is not proof of execution. Code execution is not proof of rendering. Rendering is not proof of physical correctness. Verify separately.

When subagents exist, require code and evidence from every asset-producing sub-model. Otherwise work sequentially and keep roles separate. Never claim concurrency that did not occur.

If a critical capability is missing, try actual supported alternatives. Do not invent or install assumptions. If no viable route remains, report the missing capability and impact. A missing renderer is not a successful render. A question tool is not a fallback for weak discovery.
