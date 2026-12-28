## Summary

<!-- What changed and why, in 2-3 sentences. -->

## Affected areas

- [ ] `skills/physiverse/` (stage 1: scene creation / Prepare-prompt compiler)
- [ ] `skills/gauntlet/` (stage 2 compiler + executor files)
- [ ] `skills/loop/` (stage 3: merged-prompt executor entry point)
- [ ] Installers (`install.sh` / `install.ps1`)
- [ ] Tests, docs, or `.github/` workflows

## Command chain impact

Chain: `/physiverse -> /gauntlet -> /loop`

<!-- Does this change which stage triggers the next, the merged-input rule, or the loop exit conditions (critic picks ours / human stops)? If not, write "none". -->

## Verification

- [ ] `python tests/check_package.py` passes
- [ ] `bash tests/test_installers.sh` passes
- [ ] `./tests/test_installers.ps1` passes
- [ ] Installer dry-run reviewed (no unexpected paths)
- [ ] Evidence attached for visual/render changes (actual artifacts inspected, not claimed)
- [ ] Agent worktrees cleaned up and removed (`git worktree list` shows no stale `_wt/wt/*`)

## Provenance and licenses

<!-- New third-party content? Credit it in ATTRIBUTION.md and preserve its license in the vendored folder. Write "none" if nothing was vendored. -->
