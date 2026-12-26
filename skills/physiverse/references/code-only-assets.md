# Code-Only Asset Policy

The editable source is the truth; renders and exports are derived outputs. Every deliverable asset must have a source-code generator.

## Required code-generated assets

As applicable, author from code:
- geometry, meshes, curves, procedural topology, particles, and scene graph;
- material definitions, shader code, and procedural textures;
- cameras, lights, environment parameters, and volumetric effects;
- physical properties, constraints, simulation configuration, and initial states;
- animation timelines, procedural motion, and secondary effects;
- export configuration and artifact manifests.

Choose languages/libraries only after discovering runtime support. Python, JavaScript, TypeScript, GLSL, WGSL, WebGL, WebGPU, OpenGL, and physics libraries are examples, not assumed dependencies.

## Prohibited

- Blender, Blender Python, .blend/.blend1 files, Blender rendering/export/validation, or Blender as a fallback.
- GUI-based 3D editors, manual mesh edits, sculpting, node editing, or manual finishing.
- Image-generation tools used to make deliverable images, textures, concept art, or scene assets.
- Downloaded stock models, premade meshes, texture packs, or finished scenes as deliverables.
- Passing reference screenshots or downloaded media off as generated assets.

User references may be read as evidence for reconstruction, not as generated output.

## Sub-model/asset-worker contract

Every asset worker returns source files, dependencies, exact run instructions, procedural seed/configuration, output paths/formats, execution evidence, validation, hashes, and known limitations. An image-only/binary-only/status-only return is incomplete. The coordinator verifies source/output linkage independently.

Rendered images/videos are allowed only when a code-authored scene and real code-capable renderer actually ran. Save source and rendered output separately; reopen and inspect the render.
