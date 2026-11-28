# feature-flow

A Claude Code plugin for a fixed feature workflow with user approvals: **Specification → Architecture → Plan → Build → Independent verification**. Every acceptance criterion has a stable ID that can be traced from the spec through plan and tests into the verification report. A built-in overengineering brake keeps the agent within the agreed scope.

feature-flow is a lean delta to [Superpowers](https://github.com/obra/superpowers): planning, TDD, subagent execution, review and debugging come from there.

## Prerequisites

Claude Code with the Superpowers plugin installed:

```
/plugin install superpowers@claude-plugins-official
```

## Installation

```
/plugin marketplace add benno-mueller/feature-flow
/plugin install feature-flow@feature-flow
```

Updates: `/plugin marketplace update feature-flow`, then `/plugin update feature-flow@feature-flow`. Every release raises `version` in `.claude-plugin/plugin.json`; commits without a version change do not reach installed copies.

## Usage

The skill starts on its own when you ask for a feature, a change or a bugfix in a project. You can also call it explicitly:

| Command | Effect |
|---|---|
| `/feature-flow:setup` | Adds the `CLAUDE.md` section and `docs/features/INDEX.md`, checks the project's guardrails |
| `/feature-flow <request>` | Classifies the request by size and starts the workflow (`/feature-flow:feature-flow` if the short name is taken) |
| `/feature-flow:status` | Where am I, what is the next step? |
| `/feature-flow:audit` | Lists gaps in the setup (no automatic fixes) |

The agent talks to you in your language. Project documents are written in the language set in the project's `CLAUDE.md`. All documents live in the project under `docs/` and belong to the project; a plugin update never overwrites them.

## The five phases

In the **specification**, the agent interviews you one question at a time and writes down verifiable acceptance criteria; nothing continues without your approval. The **architecture** maps every criterion to a component and lists what only you can do. The **plan** breaks the work into tasks that reference the criteria and checks that none is missing. In the **build**, every criterion first gets a failing test, then the code, with safe halt points and a frozen spec. The **independent verification** is done by a subagent without build context against the running application; a feature counts as approved only after you have confirmed the report. How much documentation is produced depends on the size class (small, medium, large).

## What the plugin contains

| Part | Purpose |
|---|---|
| `skills/feature-flow/` | The workflow skill with references, templates and the audit script ([details](skills/feature-flow/README.md)) |
| `skills/setup`, `status`, `audit` | Short commands that call the workflow skill |
| `agents/verifier.md` | Independent, read-only verifier subagent |
| `hooks/` | Asks you before a spec is edited while its feature is `in-build` (spec freeze) |
| `evals/` | Test cases; run with `claude plugin eval . --scaffold --allow-tools Write,Edit` |

## Versioning

feature-flow follows [Semantic Versioning 2.0.0](https://semver.org/). The version lives in `.claude-plugin/plugin.json`; each release gets a Git tag `v<version>`.

- **MAJOR**: changes that break existing project documents or habits, e.g. renamed status values, file paths or ID formats, removed commands.
- **MINOR**: new, backward-compatible capabilities, e.g. a new command, reference or template section.
- **PATCH**: backward-compatible fixes, e.g. clearer wording, bug fixes in the audit script or hook.

While the version is `0.y.z`, the workflow is still settling and anything may change; `1.0.0` marks the first stable workflow.

## Requirements traceability

The IDs in [DECISIONS.md](DECISIONS.md) (`ANF-…`, `NF-…`, `B-…`) refer to the unpublished requirements document `ANFORDERUNGEN.md`.

## License

[MIT](LICENSE)
