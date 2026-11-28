# feature-flow skill

The skill behind the feature-flow plugin. Installation and an overview are in the [repository README](../../README.md).

## Use

| Command | Effect |
|---|---|
| `/feature-flow:setup` | Project memory (`CLAUDE.md` section, `docs/features/INDEX.md`) and guardrail check |
| `/feature-flow <request>` | Size class, then Specification → Architecture → Plan → Build → Verification |
| `/feature-flow:status` | Status and next step per open feature |
| `/feature-flow:audit` | Runs `scripts/audit.sh`, lists findings, fixes nothing |

Without a command, the skill starts on its own for feature, change and bugfix requests in a project.

## Files

| Path | Loaded |
|---|---|
| `SKILL.md` | whenever the skill runs: rules, entry, size classes, phases, overengineering brake |
| `references/*.md` | per phase, only when needed |
| `templates/*.md` | when a project document is created |
| `scripts/audit.sh` | executed for the audit (read-only, Bash only) |

Related plugin parts: `agents/verifier.md` (independent verifier), `hooks/` (asks before a frozen spec is edited), `evals/` (test cases for `claude plugin eval`).

## Adapting

Project-specific rules belong in the project's `CLAUDE.md` or `docs/`, not in this skill, so plugin updates never overwrite them.
