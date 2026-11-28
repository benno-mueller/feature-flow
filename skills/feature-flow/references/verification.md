# Independent verification

The verifier checks the result the way a user would: against the spec and the running application, without knowing how it was built. Build context would make it check the intention instead of the result – that is why it gets nothing else.

## 1 Preconditions

- Build complete, status `in-verification`.
- The dev instance runs the commit or tag to be verified (address or start command from `CLAUDE.md`).
- The working tree is checked out at that commit or tag, so the verifier reads the same code that runs.

## 2 Dispatch

Dispatch the subagent `feature-flow:verifier` via the Agent tool. The prompt contains **only** these lines:

```
Spec: docs/features/F<nn>-<name>.md
Commit/tag: <hash or tag>
Dev instance: <address>
ACs to verify: all            # follow-up run: list of AC IDs
```

Do not add the plan, build history, subagent reports, your own assessment, known weak spots or hints. Do not use a fork of the controlling session: a fork inherits the whole conversation.

## 3 Report

- The verifier is read-only and returns the report as text. Save it unchanged as `docs/features/F<nn>-verification.md` (structure: [../templates/verification-report.md](../templates/verification-report.md)). Do not edit, soften or complete it.
- Show the user the summary: counts of `passed` / `failed` / `not verifiable`, plus security, regression and extras findings.

## 4 Findings

- The verifier repairs nothing. Turn every finding into a new plan task with its AC reference (extras: a task to remove them, or a question to the user whether a new AC is wanted).
- After the fix, run a follow-up verification with only the affected ACs (`ACs to verify: F<nn>-AC03, …`). The verifier always checks regression in addition.

## 5 Approval

Ask the user to read the report and confirm it. Set `approved` only after an explicit yes, then update `docs/architecture.md`.
