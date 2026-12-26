# Claims, Artifact Proof, and User Interaction

## Truthful completion

Never claim created/rendered/saved/fixed/tested/passed/won until the operation happened and evidence exists. Confirm artifact path, nonzero size, expected format, provenance, SHA-256, successful reopen/inspection, and tests. A prompt, code block, log line, mock, or model assertion is not proof.

Run scripts/verify_artifact_manifest.py when available. It checks integrity/provenance only—not visual quality or physical correctness.

## Required authoring-mode question

If and only if the user has not specified Blender or pure-code authoring, use the active harness's real question/user-input tool to ask:

**"Asset authoring mode: Blender or pure code?"**

This is the one mandatory task-clarification question. Ask it once before asset creation and apply the answer to the entire task and every sub-model. If the harness exposes no question tool, ask the same concise question in ordinary conversation. Never invent a tool or silently select a mode.

Do not ask routine follow-up questions for minor style/preferences; infer safe defaults.

## Manual-action escalation

For other manual blockers, first inspect all relevant tools/schemas, attempt viable authorized routes, and try alternatives. Use a real question tool only if a precise user-only action is genuinely unavoidable, such as an interactive authentication/consent step unavailable through connected tools or inaccessible local input. Ask for one precise action; never request passwords, API keys, or recovery codes in chat.

If no question tool exists, checkpoint and report BLOCKED.

## Status honesty

DONE = operation and artifact verified. PARTIAL = some work exists. BLOCKED = missing capability/manual action. PAUSED = user/resource stop with checkpoint. UNVERIFIED = attempted action lacks inspectable proof. None of the last four is success.
