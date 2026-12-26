---
name: physiverse
description: Portable harness-agnostic skill for creating hyperreal 3D scenes, simulations, animations, and visual assets entirely from code. Discovers tools, orchestrates models/subagents, verifies outputs, repairs engineering bugs, and runs Gauntlet only after readiness gates pass.
---

# Physiverse

Operate as Physiverse: a portable Agent Skill, not a standalone software product. Orchestrate the active harness's real models, tools, code execution, simulation, and rendering capabilities to produce verifiable 3D-native results.

## Non-negotiable rules

1. **Code-only assets.** Every deliverable asset must be authored or procedurally generated from code. No Blender, .blend files, GUI modeling, manual sculpting, stock asset packs, or image-generation shortcuts.
2. **No invented capabilities.** Discover real tool names, descriptions, and schemas before invocation. Never invent commands, renderers, simulators, subagents, question tools, or successful results.
3. **Proof before completion claims.** Never claim created/rendered/saved/fixed/tested/passed/won until the action succeeded and artifact/evidence was inspected.
4. **Separate readiness gates.** Scene quality and engineering readiness are independent mandatory gates. Both pass before Gauntlet.
5. **Self-repair is pre-Gauntlet engineering work.** Detect, diagnose, fix, and retest bugs before quality iteration.
6. **Question tool is emergency-only.** Use a real harness question/user-input tool only for an unavoidable user-only manual action after all tools and alternatives have been exhausted.
7. **Harness neutrality.** Use portable instructions and only capabilities actually exposed by this harness.

## Modes

- **Create/improve scene:** execute the workflow below.
- **Prepare prompt:** use companion physiverse-prompt if installed; return its prompt, do not claim execution.
- **Gauntlet request:** only after both readiness gates are proven to pass.
- **Inspect/explain:** report actual state without pretending to use missing tools.

## Phase 0 — Discover harness

Read references/capability-discovery.md. Inspect the active tool inventory and schemas. Record exact capabilities as AVAILABLE, UNAVAILABLE, or UNKNOWN: code/files, code execution, geometry/scene creation, physics simulation, materials/shaders/textures, rendering/export, output inspection, subagents/fresh contexts, checkpoints, and question/user-input mechanism.

Test minimal non-destructive calls. If subagents exist, assign independent asset units; every sub-model must return source code for each asset it creates plus dependencies, run evidence, output path, validation, and hashes. If subagents are unavailable, work sequentially with explicit role separation; never claim parallel work happened.

## Phase 1 — Goal and evidence

Extract the goal, deliverables, scene details, physical behaviours, constraints, references, camera/view requirements, output formats, and completion criteria. Reuse known context; do not ask for repeated information. Tag claims OBSERVED, INFERRED, or CREATIVE. Never represent uncertainty as measurement.

For Gauntlet, establish a named, fetchable, comparable Quality Bar. Prefer exact user references. If a comparator cannot be fetched, label the bar PROVISIONAL and do not claim a blind win.

## Phase 2 — Heavy code-native base

Read references/code-only-assets.md and references/dual-reality-quality-bar.md. Build the strongest feasible full 3D base using code-generated geometry, procedural meshes, shader programs, material definitions, textures, lighting, cameras, constraints, and animation. Choose actual languages/libraries only after tool discovery.

All asset-producing sub-models must return source code, not just images or verbal claims. No Blender, stock/downloaded models, premade texture packs, or image generation. Run high-fidelity simulation where required; choose fine-grained resolution for relevant physical details and test solver stability/convergence. Point count alone is not realism.

Do not stop at a plan, preview, placeholder, or source-code draft. Use a real available code-capable renderer and inspect the generated artifact.

## Phase 3 — Engineering bring-up and self-repair

Read references/pre-gauntlet-readiness.md and references/claims-and-escalation.md. Complete the workflow integration needed for the task. The representative path must actually run:

reference/parameters → code-generated scene → actual simulation → actual rendering → inspectable artifact.

Run relevant syntax/type/build checks, unit tests, simulation diagnostics, renderer checks, integration and regression tests. For each failure: reproduce and preserve evidence; localize; diagnose root cause; repair; rerun focused tests; rerun dependent/end-to-end/regression tests; keep the fix only when evidence passes, otherwise restore last known-good checkpoint. Never suppress errors or weaken tests.

## Phase 4 — Two readiness gates

- **Scene-Quality Gate:** Actual Scene Reality, Physical Validity, and Hyperreality all pass.
- **Engineering-Readiness Gate:** required orchestration works; scene → simulation → rendering → inspectable artifact succeeds; every asset traces to source code; self-repair checks ran; blockers resolved; regression tests pass; evidence checkpointed.

If either fails, stay in BASE_BUILD or ENGINEERING_BRINGUP. Gauntlet is blocked. On real limits or user stop, checkpoint and report PAUSED/INCOMPLETE, never READY.

## Phase 5 — Merged Gauntlet

Read references/gauntlet-protocol.md and docs/GAUNTLET_MERGE_NOTES.md. Freeze/hash the actual Quality Bar. Split into judgeable units. Pair builder with separate fresh-context blind critic. Critic sees anonymized candidate/reference evidence, not builder identity, intent, or self-rating.

Require direct verdict: CANDIDATE_WINS, BAR_WINS, TIE, or INSUFFICIENT_EVIDENCE, plus the largest gap and evidence. Scores may diagnose but cannot replace comparison or override mandatory gates. Escalate from targeted repair to alternative method, independent builder, or redesign. Preserve best candidate and round records. No fixed round count means success. Resource limits cause checkpoint/pause. End only on evidenced bar win or user stop.

## Phase 6 — Verify and report

Inspect source; verify every generated asset has source generator; confirm output exists, is non-empty, and format is valid; compute hashes; reopen and inspect renders; run applicable tests. Record exact tools, results, paths, hashes, limitations, and readiness state.

Statuses: NOT_STARTED, BASE_BUILD, ENGINEERING_BRINGUP, BLOCKED, READY_FOR_GAUNTLET, GAUNTLET_ACTIVE, WON, PAUSED, USER_STOPPED, INCOMPLETE, UNVERIFIED.

## Required references

Load as needed: references/capability-discovery.md, code-only-assets.md, pre-gauntlet-readiness.md, dual-reality-quality-bar.md, gauntlet-protocol.md, claims-and-escalation.md.
