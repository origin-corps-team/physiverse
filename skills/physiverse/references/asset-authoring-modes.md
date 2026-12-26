# Asset Authoring Mode Selection

The authoring mode is a user choice, not an assumption. It applies to the whole task and every asset/sub-model.

## Mode resolution

Choose one of:

- **BLENDER** — only when the user explicitly asks for Blender or an unambiguous Blender-native workflow.
- **CODE** — only when the user explicitly asks for pure code, programmatic/from-scratch code creation, or no Blender.
- **UNSPECIFIED** — when neither mode is explicit or the user's instructions conflict.

Do not infer a mode from "make a 3D scene", the user's past preference on an unrelated task, or whichever tool happens to be easiest.

When UNSPECIFIED, discover the harness's actual question/user-input tool and ask exactly one question:

**"Asset authoring mode: Blender or pure code?"**

Use a concise single-select choice if the tool supports it. Do not ask follow-up preference questions. If no question tool is exposed, ask the same one-line clarification in ordinary conversation. Do not start creating assets until the mode is resolved.

Once selected, persist the choice for the task. All sub-models, builders, and asset workers inherit it. Switch only when the user explicitly changes it.

## BLENDER mode

1. Discover actual Blender availability: executable/runtime, Blender Python API, exposed Blender MCP/plugin, or authorized UI control.
2. Use Blender itself to create and manage the scene and assets. Use Blender-native geometry, meshes, modifiers, Geometry Nodes, materials/shader nodes, cameras, lights, simulation, animation, and rendering as required.
3. Prefer scripted/reproducible Blender Python when suitable, but do not force a pure-code workflow when the user selected Blender. UI-based Blender work is allowed only when the harness actually exposes UI control.
4. Save the native .blend project when requested or useful, and generate requested exports through Blender.
5. Verify Blender actually ran, the .blend/output files exist, reopen the native project when possible, and inspect rendered outputs.
6. Record Blender version, mode, tool calls, scripts or UI-operation evidence, output paths, formats, sizes, and SHA-256.
7. If Blender is unavailable, do not silently switch to CODE. Report BLOCKED and identify the unavailable capability. Ask for a manual step only when a genuine user-only action remains.

## CODE mode

1. Generate every deliverable scene asset from source code/procedural code using supported code execution and rendering tools.
2. Do not use Blender, .blend files, Blender Python, GUI modeling, manual sculpting, or Blender as fallback/exporter/validator.
3. Code-generate geometry, meshes, textures, materials, shaders, cameras, lights, environments, simulation setup, animation, and exports as applicable.
4. Save source generators and generated outputs separately. Record runtime, dependencies, deterministic seeds/configuration, run evidence, output hashes, and limitations.
5. A script that has not run is not a created asset. A render that has not been reopened/inspected is UNVERIFIED.

## Rules shared by both modes

- Do not silently use stock assets, premade meshes, texture packs, or image-generation shortcuts as deliverables.
- User-supplied references may be used as evidence for reconstruction, not represented as newly generated assets.
- Heavy Hyperreality Base Build, actual simulation/rendering, self-repair, and both readiness gates apply in either mode.
- The quality bar and Gauntlet comparison are authoring-mode neutral.
- No completion claims without evidence.

## Sub-model/asset-worker contract

Every worker returns the mode used, source/project artifacts, dependencies, exact execution route, output paths/formats, validation evidence, hashes, and known limitations. For CODE, source-code generators are mandatory for all assets. For BLENDER, provide the .blend/native scene and any scripts used plus evidence of actual Blender operations. No worker may silently choose a different mode.
