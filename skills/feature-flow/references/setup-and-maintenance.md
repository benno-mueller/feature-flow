# Setup and maintenance

## 1 Setup

1. Create the project memory as described in `SKILL.md` (`CLAUDE.md` section, `docs/features/INDEX.md`). Create `docs/architecture.md` from `templates/architecture.md` with the first feature architecture.
2. Check the guardrails (section 2) and report gaps as proposals.
3. Change nothing in `.claude/settings.json`, CI or repository settings without the user's consent.

## 2 Guardrails

This skill introduces no permission rules of its own. It checks whether the project's existing rules cover these minimum rules:

| Minimum rule | Enforced by the tool, e.g. |
|---|---|
| No reading of secrets | `permissions.deny` for `Read(.env*)`, key and credential files |
| No force push | `deny` for `Bash(git push --force*)`, `Bash(git push -f*)`; branch protection with force push disabled |
| No deleting databases or folders without asking | `ask` for `Bash(rm -r*)` and database drop/reset commands of the stack |
| No tag / live deploy without the user | `ask` or `deny` for `Bash(git tag*)` and the project's deploy commands |

- Read `.claude/settings.json` (and `.claude/settings.local.json` if present; do not read other settings files with secrets).
- Branch protection is a setting of the Git host. This skill makes no network calls, so ask the user to confirm it or mark it "not checked".
- Report one line per minimum rule, classified as:
  - **enforced by the tool** – `settings.json` or branch protection blocks or asks,
  - **instruction only** – only `CLAUDE.md` says so; the agent can ignore it by mistake,
  - **missing** – with a concrete proposal (the rule to add).

## 3 Status query

On "where am I, what's next?" read `docs/features/INDEX.md`, open plans (`F<nn>-plan.md` with unticked tasks) and verification reports. Answer in at most five lines, without tables: per feature not yet `approved`, its status and the one next concrete step (incl. open `[User]` tasks and pending approvals). Say nothing about later phases. Change nothing, and do not review code or the documents – that is what the verifier and the audit are for.

## 4 Setup audit

On request only. Run the audit script from the project root (the command is in `SKILL.md`, Entry), then add the checks a script cannot do. Output a list of findings; correct nothing automatically.

The script checks:

- Line count of `CLAUDE.md` (flag above 150) and of this skill's `SKILL.md` (flag above 200).
- Spec files in `docs/features/` without an index entry, and index entries without a spec file.
- ACs without a plan task, without a recorded red test, or without a row in the verification report.
- `docs/architecture.md` missing, or older than the spec of an approved feature (Git history).
- Dates in `CLAUDE.md`, the index or specs.

Check yourself:

- Components of approved features missing from `docs/architecture.md`.
- Session or bugfix notes instead of state.
