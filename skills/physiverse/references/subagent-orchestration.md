# Domain-Specialist Sub-Agent Orchestration

## Objective

A Physiverse scene is a coordinated set of distinct systems. Give each applicable system one specialist owner so the ground, sky, water, lighting, structure, and other domains receive focused inspection and implementation. Do not use one broad "3D generalist" assignment as a substitute for domain coverage.

## Required sequence

1. **Inventory first.** Derive a scene-domain coverage matrix from the brief, references, physical interactions, and required outputs.
2. **Mark applicability.** For every domain, record APPLICABLE or NOT_APPLICABLE and a short reason. Add domains beyond the list when the scene needs them.
3. **Check the harness.** Discover whether the current harness exposes genuine sub-agent spawning, parallel tasks, isolated contexts, tool access, and worktree/file isolation. Read actual schemas before calling.
4. **Dispatch one role per applicable domain.** Use a separate sub-agent/context for each domain when possible. Never combine ground and sky into one worker just to save effort. Never assign unrelated domains to one worker unless the harness has a hard agent limit; in that case state the limit and use sequential, clearly separated role passes.
5. **Integrate deliberately.** Each worker owns a bounded asset/file/collection namespace. Shared scene files and shared mutable state have exactly one writer at a time. The coordinator performs integration.
6. **Audit coverage.** The coordinator verifies all applicable domains have completed reports, inspects representative artifacts, resolves interfaces, and records gaps.
7. **Keep the critic independent.** The final Gauntlet critic must be a fresh context that did not build or coordinate the candidate.

## Standard domain roster

| Domain | Specialist scope | Typical checks |
|---|---|---|
| Terrain / ground | Topography, soil, rocks, cliffs, slopes, erosion, terrain paths and ground contact | Scale, elevation continuity, erosion plausibility, topology, intersections, grounding |
| Sky / atmosphere | Sky, horizon, clouds, haze, fog, atmospheric depth and weather | Horizon alignment, cloud scale, scattering, visibility, weather coherence |
| Water / hydrology | Rivers, lakes, oceans, waves, shorelines, flow and fluid interaction | Surface continuity, shore contact, flow direction, reflections, solver evidence |
| Vegetation / ecology | Trees, grass, foliage, plant distribution and biome patterns | Species/biome coherence, growth scale, density, ground contact, variation |
| Architecture / structures | Buildings, bridges, walls, roads, manufactured geometry and structural plausibility | Dimensions, proportions, support, joints, collisions, reference conformity |
| Props / set dressing | Furniture, small objects, signs, tools and scene clutter | Scale, placement, duplication, contact shadows, missing/extra objects |
| Materials / surfaces | PBR materials, shaders, texture generation, UVs and surface response | Physical plausibility, texture scale, roughness/normal response, seams |
| Lighting / shadows | Sun/sky lighting, area lights, GI, exposure and shadows | Direction consistency, contact shadows, bounce, dynamic range, flicker |
| Camera / composition | Camera placement, lens, framing, composition and depth of field | Coverage, perspective, clipping, readable scale, distortion, consistent comparison views |
| Physics / simulation | Rigid/soft bodies, cloth, constraints, collisions, fluid and solver settings | Stability, contacts, timestep, convergence, boundary conditions, reproducibility |
| Animation / motion | Rigging, keyframes, motion paths and temporal continuity | Interpolation, timing, contacts, clipping, continuity, deterministic playback |
| Particles / environment FX | Rain, snow, dust, mist, smoke, debris and other requested environmental effects | Scale, distribution, temporal consistency, collision and render cost |
| Reference / reality audit | Source measurements, observed facts, provenance and evidence classification | Actual Scene Reality, units, alignment, OBSERVED/INFERRED/CREATIVE labels |
| Render / engineering QA | Scene integrity, renderer bring-up, exports, logs, reopening and regression checks | Reproducibility, missing assets, valid outputs, logs, hashes, tests |
| Independent Gauntlet critic | Blind, fresh-context comparison against frozen quality bar | Anonymity, equivalent evidence, verdict, largest gap, test-backed reasoning |

## Worker contract

Every specialist receives:
- the user's goal and approved reference set;
- the selected global authoring mode (BLENDER or CODE);
- its single bounded domain and explicit non-goals;
- shared physical, visual, scale, camera, naming, and output constraints;
- its allowed output namespace and integration interface;
- the requirement to use only actual tools/capabilities discovered by the coordinator.

Every specialist returns this structured report:

1. **Domain and status:** domain name; APPLICABLE; COMPLETE, PARTIAL, BLOCKED, or NOT_STARTED.
2. **Mode:** exact inherited authoring mode; never choose or change it independently.
3. **Evidence:** references inspected; observations vs inferences vs creative choices.
4. **Work:** assets/files/collections created or changed; exact paths and formats.
5. **Execution:** tools/commands actually invoked, important settings, dependencies, and run evidence.
6. **Validation:** checks actually run, results, output inspection, and known defects.
7. **Provenance:** generator source or native project/operation evidence as appropriate, sizes, and hashes where available.
8. **Interfaces:** assumptions, attachment points, coordinate conventions, dependencies, and conflicts with other domains.
9. **Remaining gaps:** unresolved work, limitations, and the next most valuable fix.

Never report an artifact as created if only a plan or code draft exists. A worker must not sign off the whole scene or waive either readiness gate.

## Integration and concurrency rules

- Parallelize only isolated tasks with non-overlapping writes. Different domains do not automatically imply different files.
- For CODE mode, prefer separate source modules/assets with explicit interfaces; coordinator integrates and runs the full pipeline.
- For BLENDER mode, use separate files or isolated collections/assets when supported. If workers share one Blender project or session, serialize writes and have one integration owner.
- Freeze shared coordinate system, units, scale, naming, origin, material conventions, and camera requirements before parallel build.
- Resolve material/lighting, geometry/physics, and sky/environment dependencies in an explicit integration pass.
- Maintain an asset registry and coverage matrix. Do not let a successful domain report mask a failed neighbor.
- If an applicable specialist is unavailable, mark its domain BLOCKED and identify the missing capability. Do not fabricate a worker or claim full coverage.

## Worktree system (`_wt/wt/<slug>`)

Parallel specialists work in isolated git worktrees under the repository's worktree system (full design: `docs/WORKTREE_SYSTEM.md`):

- Every parallel worker gets exactly one worktree at `_wt/wt/<slug>`, on branch `wt/<slug>`, created by the coordinator from the recorded base SHA.
- Slug by assignment: Physiverse domain specialists use `<domain>` (e.g. `terrain`, `water`); prefix the scene short-name on collision. Gauntlet builders use `builder-r<n>-<piece>`; critics use `critic-r<n>-<piece>` read-only snapshots.
- The worker writes only inside its own worktree and bounded namespace. Shared files/state (one `.blend`, scene graph, single source file) keep exactly one writer; the coordinator serializes and integrates, then removes the worktree and branch.
- `_wt/` is gitignored tooling space — worktree contents are integrated via branches, never committed directly from `_wt/`.

## No-sub-agent fallback

When the harness cannot spawn independent sub-agents:
- say that native parallel sub-agents are unavailable;
- execute the same domain work-orders sequentially as isolated role passes;
- preserve the same output report and coverage matrix;
- do not label these role passes as independent agents or independent fresh contexts;
- keep the final Gauntlet critic separate only if the harness can create a genuine fresh context. Otherwise report that blind independence is unavailable and do not claim a blind win.

## Completion criterion

The coverage matrix is complete only when every APPLICABLE domain has a specialist report with inspected evidence, and every NOT_APPLICABLE domain has a reason. Scene-Quality and Engineering-Readiness gates remain independent and mandatory.
