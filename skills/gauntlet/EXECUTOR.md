# Gauntlet Executor (merged into gauntlet skill)

Upstream: duolahypercho gauntlet-loop executor skill (MIT, see LICENSE-MIT.txt), vendored into the merged gauntlet skill as its EXECUTOR mode. Relative links below (AGENTS.md, CLAUDE.md, CODEX.md, ASSETS.md, BLENDER_MCP.md, examples.md) resolve in this same folder.

# Gauntlet Loop

**This is a game skill.** Pure prompt. No functions.

> **Physiverse integration:** When this executor runs inside a Physiverse task, Physiverse rules take precedence for everything before the Gauntlet: the user's selected authoring mode (Blender vs pure code) is never silently switched, and both readiness gates must pass before this loop starts. Inside the Gauntlet stage itself, this skill's fill-and-run fan-out, harsh critic, and blind A/B comparison execute Physiverse Phase 5. This executor is the final stage of the chain `/physiverse -> /gauntlet -> /loop`: it is triggered by gauntlet COMPILER mode's written prompt once the user sends "Go." (or by direct `/loop` invocation), with that prompt as its aim prompt, and it runs self-paced rounds until the critic picks ours blind or the human stops it. The gauntlet skill's COMPILER mode compiles the paste-ready prompt when the user wants a prompt instead of a run.

On invoke you are building a **game** to the level of a named reference game.
Fill the three-paragraph aim prompt, then **run it**. Do not paste it for the
user. Do not build a capture suite, state machine, or scoring framework around
it. The prompt *is* the method.

1. Read [AGENTS.md](AGENTS.md) — the prompt + game defaults + what not to invent.
2. Read the harness overlay for loop verbs only:
   - **Claude Code** → [CLAUDE.md](CLAUDE.md) (`/loop`, `ultracode`)
   - **Codex** → [CODEX.md](CODEX.md) (`/goal`)
3. Infer nouns from `$ARGUMENTS` / the message. Default domain = **game**. One question max if `THING` is missing.
4. Fill → execute on the game → keep going until the human stops you.

```text
/gauntlet-loop a COD-style FPS in ThreeJS
/gauntlet-loop Hades-like roguelike in Godot
/gauntlet-loop Brotato-like arena survivor in Godot
```

## Art for the game (not instead of the game)

| Need | Tool | Doc |
|---|---|---|
| Sprites, textures, UI pixels, concepts | **Image gen** | [ASSETS.md](ASSETS.md) |
| 2D hero/monsters (Brotato-like) | **Image gen sprite factory** (style lock → hero → batch → import) | [ASSETS.md](ASSETS.md) |
| Real meshes, GLB/FBX, 3D props/weapons | **Blender MCP** | [BLENDER_MCP.md](BLENDER_MCP.md) + [ASSETS.md](ASSETS.md) |

Critic grades **in-game frames** vs the real reference game. Art tools only close asset gaps — then wire into the playable build. For 2D sprite games, characters/monsters are image-gen sprites with one locked art language — not Blender, not procedural ovals.

## Do not

- Treat this as a generic site/deck skill — **games first**
- Dump the prompt and stop — **you run it**
- Invent tools, harnesses, contracts, or round machinery
- Soften the critic / lower the reference / invent a stop condition
- End after one cycle and ask whether to continue
- Mix harness verbs (`/loop` on Codex, `/goal` on Claude, `ultracode` on Codex)
- Lag the game out with capture farms / headless engine spam — the game stays playable
- Replace the game loop with endless image-gen or Blender-only rounds

Fills: [examples.md](examples.md)
