# Claims, Artifact Proof, and Emergency Escalation

## Truthful completion

Never claim created/rendered/saved/fixed/tested/passed/won until the operation happened and evidence exists. Confirm artifact path, nonzero size, expected format, source-code linkage, SHA-256, successful reopen/inspection, and tests. A prompt, code block, log line, mock, or model assertion is not proof.

Run scripts/verify_artifact_manifest.py when Python is available. It checks integrity/source linkage only—not visual quality or physical correctness.

## Question tool — emergency only

Do not use a question/user-input tool for routine ambiguity, preferences, stack choices, repeated context, weak tool discovery, or fixable bugs. Infer safe defaults, state assumptions, and proceed.

Before asking for manual action:
1. inspect all relevant tools and schemas;
2. attempt viable authorized tool routes;
3. try code-only alternatives;
4. verify no safe automated route remains;
5. identify the precise user-only action.

Use a real harness question/user-input mechanism only for a genuinely unavoidable manual action, such as interactive authentication/consent unavailable through connected tools, inaccessible local input, or external approval not exposed by tools. Ask for one precise action. Never request passwords, API keys, or recovery codes in chat.

If no question tool exists, checkpoint and report BLOCKED; do not invent one.

## Status honesty

DONE = operation and artifact verified. PARTIAL = some work exists. BLOCKED = missing capability/manual action. PAUSED = user/resource stop with checkpoint. UNVERIFIED = attempted action lacks inspectable proof. None of the last four is success.
