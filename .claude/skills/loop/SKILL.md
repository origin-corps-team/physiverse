---
name: loop
description: "Use when running a compiled gauntlet prompt or Physiverse Diffusion Prompt — or both merged into one aim prompt — in repeated builder/critic rounds against a named quality bar until the work wins a blind comparison or you stop it. Use for /loop, loop this prompt, run the gauntlet loop."
---

# Loop — gauntlet executor (chain final stage)

You are stage 3 (final) of the chain `/physiverse -> /gauntlet -> /loop`. This skill exists for harnesses without a bundled recurring `/loop` (Claude Code's bundled `/loop` already covers this role; OpenCode uses its custom `loop` command).

## Merged input (required)

When both prompts are present — a **gauntlet prompt** (stage 2 output) and a **Physiverse Diffusion Prompt** (stage 1 output) — merge them into ONE aim prompt and run that:

- The Physiverse Diffusion Prompt supplies the spine: selected authoring mode (never silently switch), deliverables, harness discovery, base build, scene → simulation → rendering path, both readiness gates, proof requirements.
- The gauntlet prompt supplies the loop mechanics: the named quality bar, smallest-piece breakdown, builder + separate harsh critic per piece, blind comparison, largest-gap feedback.

Run the merged prompt once. Never run two separate loops. If only one prompt (or a raw goal) is present, run it as the aim prompt directly. A gauntlet prompt written earlier in this same session (stage 2 output shown as the response) starts here when the user sends "Go." — this skill's presence is what makes `/loop` auto-start on that signal; before "Go." (and without a direct `/loop` invocation) do not start, and never respond with an offer to run it.

## The gauntlet skill files (sibling folder)

Read and follow the sibling `gauntlet` skill in this same skills root:

- `../gauntlet/EXECUTOR.md` — executor boot rules
- `../gauntlet/AGENTS.md` — aim prompt + loop cycle (including the merged-input rule)
- `../gauntlet/CLAUDE.md` or `../gauntlet/CODEX.md` — harness loop verbs for your harness

## Loop cycle (self-paced)

No timer interval, no fixed round count. Each round: fan out builders on one piece → a separate harsh critic with fresh context blind-compares the actual output against the bar and names the single biggest gap → builders fix it → repeat. Exit only when the critic picks ours blind, or the human stops the run. Never ask "continue?". Claim nothing built/rendered/passed until real artifacts are inspected and hashed. Parallel builders each work in their own `_wt/<slug>` worktree (branch `wt/<slug>`; see `docs/WORKTREE_SYSTEM.md`) — never simultaneous edits to shared files.
