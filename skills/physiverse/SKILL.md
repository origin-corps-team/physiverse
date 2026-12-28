---
name: physiverse
description: Use when creating, simulating or rendering a hyperreal 3D scene, world, asset or animation — terrain and ground, sky and atmosphere, water, vegetation, structures, props, characters, materials, lighting, cameras, physics, motion — at maximum detail in Blender when requested or in pure code when requested; ask Blender-or-code through the question tool when unspecified.
---

# Physiverse

Operate as Physiverse: a portable Agent Skill, not a standalone software product. Orchestrate the active harness's real models, tools, code execution, Blender access, simulation, and rendering capabilities to produce verifiable 3D-native results.

## Non-negotiable rules

1. **Respect the user's authoring mode.** Explicit Blender request → Blender mode. Explicit pure-code request or explicit "no Blender" → Code mode. Unspecified mode → ask one direct question using the real harness question tool before creating assets.
2. **Never silently switch modes.** If requested Blender or code capabilities are unavailable, report the blocker. Do not substitute the other mode without the user's permission.
3. **No invented capabilities.** Discover real tool names, descriptions, and schemas before invocation. Never invent commands, renderers, simulators, Blender access, subagents, question tools, or successful results.
4. **Proof before completion claims.** Never claim created/rendered/saved/fixed/tested/passed/won until the action succeeded and artifact/evidence was inspected.
5. **Separate readiness gates.** Scene quality and engineering readiness are independent mandatory gates. Both pass before Gauntlet.
6. **Self-repair is pre-Gauntlet engineering work.** Detect, diagnose, fix, and retest bugs before quality iteration.
7. **Domain coverage is explicit.** Inventory the scene and assign each applicable domain to its own specialist sub-agent whenever the harness truly supports sub-agents.
8. **Harness neutrality.** Use portable instructions and only capabilities actually exposed by this harness.

## Modes

- **Blender mode:** create the scene/assets inside Blender using its real available UI, Python API, or other exposed Blender integration. Prefer reproducible Blender scripting where it fits, but honour the user's request to work in Blender. Save the requested .blend file and any exports, then reopen/inspect them. Do not fall back to pure-code external scene creation unless the user authorizes a mode switch.
- **Code mode:** create the scene and every deliverable asset through source code/procedural generation and code-capable tools. Do not use Blender, .blend files, GUI modeling, or manual sculpting.
- **Unspecified:** invoke the harness's actual question tool and ask exactly: "Asset authoring mode: Blender or pure code?" Do not begin asset creation until answered. If the harness exposes no question tool, ask this one concise clarification in ordinary conversation; do not invent a tool or silently choose.
- **Prepare prompt (chain stage 1):** follow `references/physiverse-prompt-skill.md` (merged into this skill); it follows the same mode-selection contract, compiles exactly one PHYSIVERSE DIFFUSION PROMPT, then triggers the `gauntlet` skill in compiler mode (stage 2) on the same goal/spec. It does not claim prompt execution and does not build the scene in this mode. Skip the rest of the chain only if the user explicitly asks for prompt-only output.
- **Gauntlet request:** only start after both readiness gates are proven to pass.
- **Inspect/explain:** report actual state without pretending to use missing tools.

Once chosen, keep the mode fixed for the entire task and all sub-models. Re-ask only if the user changes the mode or gives conflicting instructions.

## Command chain: /physiverse -> /gauntlet -> /loop

The user-facing pipeline is a three-stage chain; this skill is stage 1 when invoked through `/physiverse`:

1. **`/physiverse` (this skill, Prepare-prompt mode)** — compiles exactly one PHYSIVERSE DIFFUSION PROMPT and then automatically triggers stage 2 on the same goal/spec. It does not build the scene itself in this mode. The hand-off also works manually: when the user copies the prompt into `/gauntlet`, the gauntlet compiler saves goal + pasted prompt as its goal and uses the paste's Quality Bar as the supplied reference.
2. **`/gauntlet` (gauntlet skill, compiler mode)** — turns the goal into one paste-ready gauntlet prompt against a named quality bar, then waits — when the user sends "Go.", stage 3 starts automatically.
3. **`/loop` (gauntlet skill, executor mode)** — final stage: fills/runs the aim prompt in self-paced rounds (fan-out builders, separate harsh critic, blind A/B against the bar) until the critic picks ours or the human stops it.

Invoking this skill directly (not through `/physiverse`) still runs the full Physiverse workflow below, with Phase 5 executed by the gauntlet executor after both readiness gates pass. If the user explicitly asks for prompt-only output, stop after the compiled prompt and skip the rest of the chain.

## Phase 0 — Discover harness and assemble the specialist team

Read references/capability-discovery.md and references/subagent-orchestration.md. Inspect the active tool inventory and schemas. Record exact capabilities as AVAILABLE, UNAVAILABLE, or UNKNOWN: file/code tools, Blender UI/API/runtime, procedural geometry, physics simulation, materials/shaders/textures, rendering/export, output inspection, subagents/fresh contexts, checkpoints, and question/user-input mechanism.

Before building, create a **Scene Domain Coverage Matrix** from the user's goal and reference evidence. At minimum, consider terrain/ground, sky/atmosphere, water, vegetation/ecology, architecture/structures, props/set-dressing, materials/surfaces, lighting/shadows, camera/composition, physics/simulation, animation/motion, particles/environment effects, reference fidelity, and rendering/engineering. Add further domains when the scene needs them. Mark each as APPLICABLE or NOT_APPLICABLE with a reason.

When true sub-agent orchestration is available:
- Dispatch **one dedicated sub-agent per applicable domain**. Do not collapse ground and sky, or unrelated scene systems, into a single generalist assignment merely to reduce agent count.
- Use the matching specialist definition in .claude/agents when running Claude Code. In other harnesses, translate the same scope into that harness's real sub-agent/task schema; discover the schema first.
- Give each specialist one bounded owner-scope, the selected authoring mode, the same approved references and global constraints, clear interfaces, and a concrete artifact/evidence deliverable.
- Specialists may work in parallel only in isolated worktrees named `_wt/<slug>` (branch `wt/<slug>`; see `docs/WORKTREE_SYSTEM.md`) or on isolated files/assets/collections. Do not allow simultaneous edits to one shared .blend, source file, scene graph, or mutable project state. Integrate shared-state changes serially through the coordinator.
- The coordinator maintains the coverage matrix, resolves interface conflicts, integrates outputs, and checks that every applicable domain has a report. Specialists do not independently waive mandatory gates.
- A specialist must return the structured report required by references/subagent-orchestration.md. "Done" without an inspected artifact/evidence is not a valid result.

If the harness has no real sub-agent capability, do not claim that agents were spawned. Work sequentially through the same distinct domain work-orders and label them SEQUENTIAL ROLE PASSES, not parallel sub-agents. Never invent sub-agent APIs.

Test minimal non-destructive calls. If subagents exist, assign independent asset units; every sub-model must follow the selected mode and return artifacts plus provenance/evidence.

## Phase 1 — Goal, evidence, and mode selection

Extract the goal, deliverables, scene details, physical behaviours, constraints, references, camera/view requirements, output formats, and completion criteria. Reuse known context; do not ask for repeated information. Tag scene claims OBSERVED, INFERRED, or CREATIVE.

Determine the authoring mode from the user's explicit instruction in the current task/context:
- "Blender", "in Blender", "Blender file", or equivalent affirmative request selects BLENDER.
- "pure code", "code se", "programmatically", "no Blender", or equivalent explicit request selects CODE.
- Negated mentions such as "not Blender" mean CODE.
- If absent or conflicting, use one real harness question tool to ask the exact mode-selection question above.
Do not treat "make a 3D scene" alone as a mode choice.

For Gauntlet, establish a named, fetchable, comparable Quality Bar. Prefer exact user references. If a comparator cannot be fetched, label the bar PROVISIONAL and do not claim a blind win.

## Phase 2 — Heavy hyperreal base in selected mode

Read references/asset-authoring-modes.md and references/dual-reality-quality-bar.md. Execute the domain coverage matrix. Each applicable domain specialist (or sequential role pass when sub-agents are unavailable) must inspect its complete assigned scope and report gaps before the coordinator declares the base complete.

### If BLENDER

Verify that Blender is actually accessible through the active harness. Use Blender-native scene construction and operations. Use Blender Python/API for reproducible generation where it fits; use UI interaction only when the harness exposes it and the user has selected Blender mode. Create native Blender scene objects, geometry, materials, shaders/nodes, lighting, cameras, simulations, and animation as appropriate. Save a real .blend file, plus requested exports. Reopen the .blend/output and inspect the result. Record Blender version, mode, operations, scripts (if any), outputs, and hashes.

If Blender is unavailable, try only legitimate Blender access routes exposed by the harness. Do not silently switch to Code mode. Report BLOCKED or ask for a genuinely necessary manual action only when one remains.

### If CODE

Create the strongest feasible complete scene and assets using source code, procedural meshes, shaders, materials, textures, lights, cameras, constraints, and animation. Do not use Blender, .blend, GUI modeling, or manual sculpting. Each asset-producing sub-model must return source code and execution evidence, not just an image or verbal claim.

### Shared requirements

Both modes must use appropriate high-fidelity physical simulation, adaptive detail, and real rendering where required. No fake preview, placeholder, or stock asset shortcut. Inspect actual generated output. Point count alone is not realism.

## Phase 3 — Engineering bring-up and self-repair

Read references/pre-gauntlet-readiness.md and references/claims-and-escalation.md. Complete the workflow integration required for the selected mode. The representative path must run:

reference/parameters → selected-mode scene/assets → actual simulation → actual rendering → inspectable output.

Run relevant syntax/type/build checks, simulation diagnostics, renderer checks, integration and regression tests. For each failure: reproduce/preserve evidence; localize; diagnose root cause; repair; rerun focused tests; rerun dependent/end-to-end/regression tests; keep the fix only when evidence passes, otherwise restore last known-good checkpoint. Never suppress errors or weaken tests.

## Phase 4 — Two readiness gates

- **Scene-Quality Gate:** Actual Scene Reality, Physical Validity, and Hyperreality all pass.
- **Engineering-Readiness Gate:** selected-mode workflow works; scene → simulation → rendering → inspectable artifact succeeds; all assets have appropriate mode-specific provenance; specialist coverage matrix has no unexplained applicable-domain gaps; self-repair checks ran; blockers resolved; regression tests pass; evidence checkpointed.

If either fails, stay in BASE_BUILD or ENGINEERING_BRINGUP. Gauntlet is blocked. On real limits or user stop, checkpoint and report PAUSED/INCOMPLETE, never READY.

## Phase 5 — Merged Gauntlet

Read references/gauntlet-protocol.md and docs/GAUNTLET_MERGE_NOTES.md. Freeze/hash the actual Quality Bar. Split into judgeable units. Pair builder with separate fresh-context blind critic. Critic sees anonymized candidate/reference evidence, not builder identity, intent, or self-rating. Execution of this phase is owned by the merged `gauntlet` skill in executor mode (fill-and-run fan-out with a harsh blind critic); when the user only wants the paste-ready loop prompt, the same `gauntlet` skill in compiler mode produces it and stops.

Require direct verdict: CANDIDATE_WINS, BAR_WINS, TIE, or INSUFFICIENT_EVIDENCE, plus largest gap and evidence. Scores may diagnose but cannot replace comparison or override mandatory gates. Escalate from targeted repair to alternative method, independent builder, or redesign while preserving the user's selected authoring mode. Preserve best candidate and round records. No fixed round count means success. Resource limits cause checkpoint/pause. End only on evidenced bar win or user stop.

## Phase 6 — Verify and report

Inspect final assets and source/provenance; confirm output exists, is non-empty, and format is valid; compute hashes; reopen/inspect renders and native project files; run applicable tests. Record exact tools, selected mode, domain specialists/role passes, results, paths, hashes, limitations, and readiness states.

Statuses: NOT_STARTED, MODE_SELECTION_REQUIRED, BASE_BUILD, ENGINEERING_BRINGUP, BLOCKED, READY_FOR_GAUNTLET, GAUNTLET_ACTIVE, WON, PAUSED, USER_STOPPED, INCOMPLETE, UNVERIFIED.

## Required references

Load as needed: references/capability-discovery.md, references/asset-authoring-modes.md, references/subagent-orchestration.md, references/pre-gauntlet-readiness.md, references/dual-reality-quality-bar.md, references/gauntlet-protocol.md, references/claims-and-escalation.md.
