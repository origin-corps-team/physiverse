# Worktree system (`_wt`, `wt/*/`)

Agents that work in parallel never edit the same tree. Every parallel worker gets its own git worktree under one predictable, ignored workspace root, so any harness or human can find, inspect, integrate, and clean up agent work deterministically.

## Layout

```text
<repository>/
  _wt/                          <- gitignored workspace root (tooling only, never committed)
    wt/
      terrain/                  <- one worktree per agent: _wt/wt/<slug>/
      water/
      builder-r1-terrain/
      critic-r1-terrain/
```

- `_wt/` is the single root for all agent worktrees in this repository. The leading underscore keeps it at the top of listings; `.gitignore` excludes it entirely.
- `wt/*/` is the pattern every worktree follows: `_wt/wt/<slug>/`.
- Every worktree has a mirror branch named `wt/<slug>`.

## Slug grammar

Lowercase kebab-case, `[a-z0-9][a-z0-9-]*`, kept short (Windows path limits). One slug per agent assignment:

| Worker | Slug pattern | Example |
|---|---|---|
| Physiverse domain specialist | `<domain>` | `terrain`, `water`, `vegetation` |
| Gauntlet builder | `builder-r<n>-<piece>` | `builder-r1-terrain` |
| Gauntlet critic | `critic-r<n>-<piece>` | `critic-r1-terrain` |
| Focused fix / experiment | `fix-<slug>` / `exp-<slug>` | `fix-shadow-acne` |

If a slug would collide (same domain on a second scene), prefix the scene short-name: `<scene>-<domain>`.

## Lifecycle

Coordinator creates, integrates, and removes worktrees. Workers never merge each other's branches.

```bash
# create (base = coordinator's current HEAD, recorded in the assignment)
git worktree add _wt/wt/<slug> -b wt/<slug> <base-sha>

# inspect
git worktree list

# integrate (coordinator only, serially: merge / cherry-pick / PR)
git -C _wt/wt/<slug> status

# remove after integration
git worktree remove _wt/wt/<slug>
git branch -d wt/<slug>
git worktree prune   # clear stale registrations
```

## Rules

1. **One agent, one worktree, one writer.** A worker writes only inside its own `_wt/wt/<slug>/` and only to its bounded namespace (files, assets, collections, or scene modules named in its assignment).
2. **Shared state stays serial.** One shared `.blend`, scene graph, source file, or mutable project state has exactly one writer at a time. Parallel work on shared state is serialized by the coordinator, never raced.
3. **Critic independence.** The Gauntlet critic works from a fresh context and inspects integrated evidence (or a read-only snapshot in `critic-r<n>-<piece>`); it never edits the candidate it is judging.
4. **Integration is coordinator-only and deliberate.** The coordinator inspects each worktree's diff and evidence, integrates serially, runs the full pipeline, and only then removes the worktree and branch.
5. **No harness, no worktree.** When a harness cannot spawn sub-agents, work runs as sequential role passes in the main tree (see `references/subagent-orchestration.md`); do not label role passes as parallel agents, and do not create worktrees nobody owns.
6. **Cleanup is part of done.** A finished assignment ends with its worktree removed and branch deleted (or intentionally kept with the reason recorded). `git worktree list` should show no stale `_wt/wt/*` entries at handoff.

## Where this is wired in

- `skills/physiverse/references/subagent-orchestration.md` — specialists: parallel dispatch uses `_wt/wt/<slug>`.
- `skills/physiverse/SKILL.md` — Phase 0 parallel-isolation rule names this system.
- `skills/gauntlet/AGENTS.md` and `skills/loop/SKILL.md` — loop builders work in `_wt/wt/builder-r<n>-<piece>` worktrees; critics stay independent.
- `.github/PULL_REQUEST_TEMPLATE.md` — cleanup checkbox for contributed work.
