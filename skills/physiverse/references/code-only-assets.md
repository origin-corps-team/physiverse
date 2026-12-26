# Legacy reference: code-only asset policy

This path is retained for compatibility with earlier Physiverse revisions. Asset authoring is no longer globally code-only.

Load **asset-authoring-modes.md** for the current mandatory mode-selection contract:
- Explicit Blender request → BLENDER mode.
- Explicit pure-code/no-Blender request → CODE mode.
- Unspecified or conflicting request → ask "Asset authoring mode: Blender or pure code?" using the harness question tool when available.

Do not follow any older blanket prohibition on Blender in this legacy file. The selected mode applies to every sub-model and asset in the task.
