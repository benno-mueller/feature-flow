---
name: feature-flow
description: Fixed feature workflow Specification → Architecture → Plan → Build → Independent verification, with user approvals, stable acceptance-criteria IDs traced end to end, and a built-in overengineering brake. Extends Superpowers. Use this skill whenever a project with docs/features/ gets a new feature, a change, a bugfix or a verification request, when the user asks "where am I / what's next?", or when a project should be set up or audited for this workflow – even if the skill is not named explicitly.
argument-hint: "[request | status | audit | setup]"
---

# feature-flow

Every feature passes through **Specification → Architecture → Plan → Build → Independent verification**. Each acceptance criterion (AC) has a stable ID that runs through every document down to the verification report. That way you can show, for every criterion, that it was built and verified, and for every change, why it exists.

This skill is a **delta to Superpowers**. Brainstorming, planning, TDD, subagent execution, review and debugging come from there; this file only adds what Superpowers does not do. If Superpowers is not installed, tell the user and point to this plugin's README.

## Ground rules

- **Only the user approves.** Set `spec-approved` and `approved` only after the user's explicit consent. Silence, "fine" in answer to another question, or a green check are not approvals.
- **State, not history.** `CLAUDE.md`, `INDEX.md` and all documents describe how things *are*. No session logs, no bugfix notes, no "done today" entries; Git holds the history.
- **IDs are stable.** Feature IDs `F<nn>` and AC IDs `F<nn>-AC<nn>` are never reused or renumbered. Mark removed items as `dropped`.
- **One question at a time**, each with your recommendation, via the question tool (AskUserQuestion).
- **Language:** talk to the user in the language they write in. Write project documents in the language set in the project's `CLAUDE.md`; if none is set, in the user's language. Keep IDs and status values from the templates unchanged.
- **Project-specific stays in the project.** Adjustments belong in the project's `CLAUDE.md` or `docs/`, never in this skill, so a skill update never overwrites them.

## Entry

Classify the request first:

| Request | Do |
|---|---|
| `setup`, or project without `docs/features/INDEX.md` | Project memory (below) and guardrails, see [references/setup-and-maintenance.md](references/setup-and-maintenance.md) |
| `status` ("where am I, what's next?") | Status query: at most five lines – per open feature its status and the one next step; nothing about later phases, change nothing. Details: [references/setup-and-maintenance.md](references/setup-and-maintenance.md) |
| `audit` | Setup audit: run `bash "${CLAUDE_SKILL_DIR}/scripts/audit.sh" "${CLAUDE_SKILL_DIR}/SKILL.md"` from the project root, then see [references/setup-and-maintenance.md](references/setup-and-maintenance.md) |
| new feature, change, bugfix | Size class, then the phases |

## Project memory

The memory consists of exactly three things. A fresh chat needs nothing more to continue.

1. **`CLAUDE.md`** following [templates/claude-md-section.md](templates/claude-md-section.md). If a `CLAUDE.md` exists, add the missing sections and replace nothing. Fill in only what you can verify in the project (e.g. commands from `package.json`); ask for the rest. [references/example-profile.md](references/example-profile.md) shows a filled-in example.
2. **`docs/features/INDEX.md`** following [templates/index.md](templates/index.md): the only feature overview.
3. **`docs/architecture.md`** following [templates/architecture.md](templates/architecture.md): current state of the system (see Phase 2).

Layout in the project – pass these paths to Superpowers instead of its defaults under `docs/superpowers/`:

```
docs/architecture.md                    current state, project-wide
docs/features/INDEX.md                  overview: ID, name, status, link
docs/features/F<nn>-<name>.md           specification (one feature, one file)
docs/features/F<nn>-architecture.md     feature architecture (size "large" only)
docs/features/F<nn>-plan.md             plan including progress
docs/features/F<nn>-verification.md     verification report
```

**Status** (kept only in the index, never in the spec):
`idea → spec-approved → architecture-approved → planned → in-build → in-verification → approved`
Sizes "small" and "medium" skip `architecture-approved`.

## Size class

Before every feature request, classify it and propose the class to the user with a one-line reason:

| Class | Typical | Documents |
|---|---|---|
| **small** | text change, bugfix, single style | no new spec, no architecture: add the AC to the affected feature's spec, or as a one-liner in its plan; test red → green; short verification of that AC plus regression |
| **medium** | new behaviour within existing structure | spec and plan; architecture as the last section of the spec file |
| **large** | new components, data, access rights | full workflow |

Approvals are never skipped in any class; only the amount of documentation scales.

For **small**, skip the interview and Phase 2 and create no new files: propose the new or changed AC to the user as one line (their yes is the spec approval), add it to the affected feature's spec, then test red → green and run the verifier for that AC only (Phase 5). If a small request fits no existing feature, ask the user where it belongs.

## Phase 1: Specification

Read [references/specification.md](references/specification.md) first. In short: check whether the request belongs to an existing feature; interview one question at a time without inventing requirements; write the spec from [templates/spec.md](templates/spec.md); add the index entry as `idea`; end with the approval question. No approval, no next phase.

## Phase 2: Architecture

Read [references/architecture.md](references/architecture.md) first. In short: read `docs/architecture.md`; map every AC to a component or flow in a coverage table; record decisions with alternatives; list everything only the user can do. Size "large" uses [templates/feature-architecture.md](templates/feature-architecture.md) and ends with an approval question; "medium" writes the same content as a section of the spec file and needs no extra approval.

## Phase 3: Plan and Phase 4: Build

Read [references/plan-and-build.md](references/plan-and-build.md) first. In short:

- Plan with `superpowers:writing-plans` into `docs/features/F<nn>-plan.md`. Every task names its AC IDs; before the build, every AC must appear in at least one task. Tasks for the user are marked `[User]`.
- Build with `superpowers:subagent-driven-development` and `superpowers:test-driven-development`. Every AC gets a test whose failure is recorded before implementation. The spec is frozen during the build; the plugin's hook asks the user before a spec of a feature `in-build` is edited. Only the controlling session marks a task done.

## Phase 5: Independent verification

Read [references/verification.md](references/verification.md) first. In short: dispatch the `feature-flow:verifier` subagent with **only** the spec path, the commit or tag, and the address of the running dev instance – no plan, no build history, no subagent reports. Store its result as `docs/features/F<nn>-verification.md` from [templates/verification-report.md](templates/verification-report.md). Findings become new plan tasks. Set `approved` only after the user has read and confirmed the report.

## Overengineering brake

The goal is the agreed scope, not the best imaginable solution. Extras cost review time, add risk and hide what was actually asked for.

1. **Traceability.** Every code change must trace back to an AC or a plan task. Code without such a reference is reported by the verifier as "extra without requirement".
2. **Self-check before adding** a dependency, abstraction, configuration option, file or layer – answer for yourself:
   - Which AC requires this?
   - Can it be done with what already exists?
   - Is it demonstrably needed more than once in this feature?
   If you cannot answer the first question with an AC ID, ask the user instead of building it.
3. **Deliberately not built.** Every build completion lists at most 5 points you deliberately left out and why (reference to "Out of scope" or to a missing AC).
4. **Brake on the process itself.** Do not propose additional documents, rules or verification steps beyond this skill unless the user asks for them.
