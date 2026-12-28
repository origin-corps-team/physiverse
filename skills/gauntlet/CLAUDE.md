# Gauntlet Loop — Claude Code Overlay

Shared core: [AGENTS.md](AGENTS.md). **Game skill.**

## Verbs for the prompt

| Slot | Value |
|---|---|
| `LOOP_VERB` | `/loop` |
| `CLOSING_TAIL` | ` and ultracode` |

## On gauntlet EXECUTOR mode (via `/loop`)

This executor is stage 3 (final) of the chain `/physiverse -> /gauntlet -> /loop`. Fill the three paragraphs in AGENTS.md (or adopt the compiled prompt handed down the chain). Run them on a **game**. Enable `/loop` + ultracode if the host supports it: Claude Code's bundled `/loop` reruns the prompt repeatedly while the session stays open, self-paced when no interval is given — here it drives one gauntlet cycle per piece (fan-out builders, separate harsh critic, blind compare to the real reference **game**) and repeats until the critic picks ours or the human stops it. Keep going. Never poll on an interval for gauntlet work, never stop after a fixed round count, never ask "continue?".

Art gaps: image gen vs Blender — [ASSETS.md](ASSETS.md). Blender connect — [BLENDER_MCP.md](BLENDER_MCP.md).

Do not invent helper scripts, capture suites, state files, or contracts. Pure prompt only.

Stop when the human stops you. Never ask "continue?"
