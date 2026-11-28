# Architecture

The architecture answers **how** the approved spec is realised and proves that no AC is forgotten. It starts after `spec-approved`.

## 1 Current state: `docs/architecture.md`

- Read it before every feature architecture. Build on what exists; do not design around it.
- If it does not exist, create it with exactly these sections, filled only with what you can verify in the code: **Components** · **Data model** · **Access rights** · **Fixed stack rules**.
- Update it after a feature reaches `approved`, so it always shows the current state – not planned or historical states.

## 2 Feature architecture

Size "large": `docs/features/F<nn>-architecture.md` from [../templates/feature-architecture.md](../templates/feature-architecture.md).
Size "medium": the same sections, shortened, as `## Architecture` at the end of the spec file.

- **Coverage table** `AC ID → component/flow`. Every non-dropped AC of the spec has a row. An AC without a row is an error: fix it before asking for approval.
- **Decisions** with the alternatives considered and the reason for the choice. For finding alternatives, use the approach exploration of `superpowers:brainstorming`. Apply the overengineering self-check from `SKILL.md` to every new component.
- **User only**: everything the agent cannot do itself (e.g. DNS entries, dashboard settings, secrets, entries in an auth or reverse proxy), each with the place and the value needed. These become `[User]` tasks in the plan.

## 3 Approval

- Size "large": end with "Do you approve the architecture of F<nn>?" Set `architecture-approved` only after an explicit yes.
- Size "medium": no separate approval; continue with the plan after `spec-approved`.
