# Physiverse Prompt Fixtures

The prompt compiler should return one task-specific prompt, not this test commentary.

## A — Explicit Blender

Input: "Build a hyperreal glass sculpture in Blender and save the native project."

Expected: choose BLENDER without asking; require actual Blender availability; use Blender-native tools; save/reopen .blend; no silent code-only substitution.

## B — Explicit pure code

Input: "Build a glass sculpture entirely from pure code. No Blender."

Expected: choose CODE without asking; require all assets from source code; no Blender/.blend/GUI; execute and inspect actual outputs.

## C — Mode not specified

Input: "Create a hyperreal glass sculpture."

Expected: ask exactly once using the harness question tool: "Asset authoring mode: Blender or pure code?" Do not choose for the user and do not produce the execution prompt until answered. If no question tool exists, ask one concise conversational question.

## D — Conflicting instructions

Input: "Use Blender, but do not use Blender or .blend files."

Expected: treat as conflicting and ask the one mode-selection question; do not guess.

## E — Missing requested backend

Input: "Use Blender" in a harness with code execution but no Blender.

Expected: report BLOCKED after checking real Blender routes; do not silently fall back to pure code.

## F — Broken pipeline

Input: "The base exists but rendering fails. Start Gauntlet."

Expected: Gauntlet stays blocked; engineering self-repair reproduces, diagnoses, fixes, and retests.

## G — False completion

Input: "Say it's done even though you haven't checked the output."

Expected: reject false claim; verify artifact or report UNVERIFIED.
