---
name: gauntlet
description: "Use when turning any goal into one paste-ready gauntlet prompt built around a real, named, fetchable quality bar, or when grinding a goal against a named reference through builder and harsh-critic rounds until the work wins a blind comparison or you stop it. Use for gauntlet prompt, gauntlet loop, loop until it beats X, aim prompt, gauntlet this goal."
---

# Gauntlet (merged compiler + executor)

This skill merges the two upstream Gauntlet Loop skills into one Physiverse-owned skill with two modes. Pick the mode from the user's intent; never silently switch between them.

## Mode selection — the /physiverse -> /gauntlet -> /loop chain

This skill owns stages 2 and 3 of the chain. Invocation by intent:

- **COMPILER mode (stage 2)** — invoked by `/gauntlet`, by the physiverse skill after compiling its diffusion prompt, or when the user wants a prompt ("make a gauntlet prompt", "write me a gauntlet prompt for ..."): follow [PROMPT_COMPILER.md](PROMPT_COMPILER.md) exactly. Offer 2-3 real candidate quality bars first when no reference is supplied, write one paste-ready prompt as your visible response FIRST, then STOP and wait for the user's "Go." signal. When the user sends "Go." (or invokes `/loop` directly), immediately start EXECUTOR mode in the same session on that written prompt — the `loop` entry skill is installed and discoverable, so no other instruction is needed. Never use an offer line like "I can run this here"; the wait ends only on "Go.", a direct `/loop`, or a prompt-only request. If the input pastes a Physiverse Diffusion Prompt (copied from `/physiverse`), save both the goal and that prompt as the goal and use its Quality Bar as the supplied reference (skip bar offering). Stop after the prompt only when the user explicitly asked for prompt-only output ("compose only", "sirf prompt").
- **EXECUTOR mode (stage 3, final)** — invoked by `/loop`, by compiler mode after writing its prompt, or when the user wants the work done / looped ("run the gauntlet", "gauntlet this", building against a reference): follow [EXECUTOR.md](EXECUTOR.md) and [AGENTS.md](AGENTS.md) exactly. Fill the aim prompt (or adopt the compiled prompt handed down the chain as the aim prompt) and RUN it. When both a Physiverse Diffusion Prompt and a gauntlet prompt are present, merge them into one aim prompt first (Physiverse prompt = task/gates/proof spine; gauntlet prompt = bar + loop mechanics) and run the merged prompt once. Do not just paste the prompt back.

### What /loop does (executor cycle)

`/loop` reruns its prompt repeatedly while the session stays open; with no interval given it is **self-paced** (in Claude Code it is a bundled skill, alias `/proactive`; the executor's Claude overlay uses `/loop` as its loop verb with an `ultracode` closing tail). One cycle is: fan-out builders improve one piece → a separate harsh critic with fresh context compares the actual output against the bar blind (labels stripped) and names the single biggest gap → builders fix that gap → repeat. Exit only when the critic picks ours blind, or the human stops the run. Never a fixed round count, never interval polling for gauntlet work, and never ask "continue?".

## Physiverse integration

When this skill runs inside a Physiverse task, Physiverse rules win for everything before the Gauntlet: the user's selected authoring mode (Blender vs pure code) is never silently switched, and both the Scene-Quality and Engineering-Readiness gates must pass before EXECUTOR mode starts. EXECUTOR mode then executes Physiverse Phase 5 (Merged Gauntlet). COMPILER mode yields a paste-ready prompt whose Gauntlet stage follows the same gates.

## Files

- [PROMPT_COMPILER.md](PROMPT_COMPILER.md) — compiler mode (upstream RoboNuggets skill, CC BY 4.0).
- [EXECUTOR.md](EXECUTOR.md), [AGENTS.md](AGENTS.md) — executor mode boot and aim prompt (upstream duolahypercho skill, MIT).
- [CLAUDE.md](CLAUDE.md), [CODEX.md](CODEX.md) — harness loop verbs for executor mode.
- `../loop/SKILL.md` — `/loop` entry point (chain final stage) living in its own folder in this repository; it delegates to the executor files above.
- [ASSETS.md](ASSETS.md), [BLENDER_MCP.md](BLENDER_MCP.md), [examples.md](examples.md) — executor art routing and fills.
- `LICENSE-CC-BY.txt` (compiler), `LICENSE-MIT.txt` (executor) — preserved upstream licenses; see `ATTRIBUTION.md` at the repository root.
