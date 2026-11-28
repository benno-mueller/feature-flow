<!-- Template for the project CLAUDE.md. Extend an existing CLAUDE.md, do not replace it.
     Enter only what can be verified, ask the user for the rest. Describe state, no history. -->

## Product

<!-- What is the project, for whom? 2–3 sentences. -->

## Stack

<!-- Language/framework, runtime version and where it is pinned. -->

- Start: `<command>`
- Test: `<command>`
- Build: `<command>`
- Required check before merge: `<command or CI job>`

## Workflow per feature

This project uses the feature-flow plugin (skill `feature-flow`, requires Superpowers):
Specification → Architecture → Plan → Build → Independent verification.

- Overview: `docs/features/INDEX.md`, current state: `docs/architecture.md`
- Document language: <e.g. English>
- Approvals (spec, completion) are given by the user only.
- Safe halt point: <e.g. one PR per task, merge only with green required check>
- Dev instance for verification: <address or start command>
- Release / versioning: <e.g. SemVer tag vX.Y.Z or date tag, set by the user only>

## Document rights

| Document | Agent may |
|---|---|
| Spec `F<nn>-<name>.md` | draft; after approval change only with the user's consent |
| `INDEX.md` | maintain status; approval statuses only after consent |
| `architecture.md` | update after a feature is approved |
| Plan `F<nn>-plan.md` | create, maintain progress; never tick `[User]` tasks |
| Verification report | content from the verifier subagent only |

## Conventions

<!-- Project-specific: branch names, commit style, code style, UI language. -->
