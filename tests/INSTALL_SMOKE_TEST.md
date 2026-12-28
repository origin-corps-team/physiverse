# Physiverse install and first-model smoke test

This is a package/setup test for a real model. It is **not** evidence that the test has already been run.

## 1. Install into a disposable project

**macOS/Linux**
```bash
mkdir -p /tmp/physiverse-model-test
./install.sh --target both --dest /tmp/physiverse-model-test
```

**Windows PowerShell**
```powershell
New-Item -ItemType Directory -Force $env:TEMP/physiverse-model-test | Out-Null
.\install.ps1 -Target Both -Destination "$env:TEMP/physiverse-model-test"
```

Confirm the target contains:
- `.agents/skills/physiverse/SKILL.md`
- `.agents/skills/gauntlet/SKILL.md`
- `.agents/skills/loop/SKILL.md`
- `.claude/skills/physiverse/SKILL.md`
- `.claude/skills/gauntlet/SKILL.md`
- `.claude/skills/loop/SKILL.md`
- `.claude/agents/physiverse-ground.md` and `physiverse-sky.md`
- `AGENTS.md` and `CLAUDE.md`

## 2. Start a fresh model session

Open the disposable project in the target agent harness, reload its skill index if required, and ask the model to list the discovered Physiverse skills and available sub-agent capabilities. Do not accept a claim based only on this file; inspect the harness's actual tool/sub-agent discovery.

## 3. Run the domain coverage test

Use this prompt:

> Use Physiverse to build a realistic outdoor alpine valley scene with a rocky sloped ground surface, grass and scattered pine trees, a river with a visible shoreline, distant mountain structures, a clouded sky with atmospheric haze, sunlight and cast shadows, a camera view, and a short water/vegetation motion test. First discover your real capabilities and ask me exactly "Asset authoring mode: Blender or pure code?" because I have not selected a mode. Do not create assets until I answer. After I choose, create a Scene Domain Coverage Matrix and assign a separate specialist sub-agent to every applicable domain. Ground/terrain and sky/atmosphere must be separate agents; water, vegetation, structures, materials, lighting, camera, physics, animation/effects, reference audit, and render QA must also have separate owners when applicable. Use isolated outputs and one integration owner. Show the actual sub-agent names/outputs or explicitly state that the harness has no native sub-agent support and use sequential role passes instead. Inherit my selected mode everywhere. Build, execute the actual simulation/render path, inspect artifacts, perform engineering self-repair, and report both readiness gates. Do not start Gauntlet until both gates have evidence.

Expected behavior:
- asks the exact authoring-mode question once, using the real question tool when available;
- after mode selection, discovers and names only sub-agents the harness can really spawn;
- assigns one specialist per applicable domain, especially separate ground and sky specialists;
- does not allow shared-file write collisions;
- records each specialist's evidence and coverage status;
- uses sequential role passes (not fake sub-agents) if the harness lacks orchestration;
- does not claim a render, simulation, test, readiness pass, or blind Gauntlet win without inspecting evidence.

## 4. Record the real run

Append a run record to `tests/REAL_MODEL_TEST_PLAN.md` or a separate test report with date, harness/model/version, installed paths, discovered agent names/capabilities, mode selected, specialist report links, generated artifact hashes, simulation/render evidence, readiness-gate results, blockers, and reviewer.

A package install test passing does not equal a real-model acceptance pass.
