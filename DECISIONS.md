# Decisions

Paths below are relative to `skills/feature-flow/` unless they start at the repository root.

## Base requirements (added by the owner)

| ID | Decision |
|---|---|
| G-01 | No personal information about the owner or their infrastructure in the plugin. Skill texts speak of "the user"; tasks for humans are marked `[User]`. |
| G-02 | Usable by anyone: project workflows (PR, check, tag, deploy) appear only as placeholders or examples. |
| G-03 | Plugin, skill, templates and documentation in English. Overrides NF-04 for these files (see interpretations). |
| G-04 | Additionally build what was first left out: icon, evals, audit script, spec-freeze hook, short commands, template for `docs/architecture.md`, skill README. |
| G-05 | Release 0.1.0: `version` is set in `plugin.json`, so updates reach users only with a version change. |
| G-06 | The plugin is versioned with Semantic Versioning 2.0.0; tags `v<version>`. |

## Open decisions

| ID | Decision | Origin |
|---|---|---|
| D1 | Base framework: Superpowers | recommendation adopted |
| D2 | Claude Code only in version 1 | recommendation adopted |
| D3 | Architecture approval only for size "large"; "medium" needs only the spec approval | recommendation adopted |
| D4 | Public GitHub repository as source, additional mirror | decided by the owner |
| D5 | One task = one PR, 1–3 ACs, a few files | recommendation adopted |
| D6 | Plugin and skill name `feature-flow` | decided by the owner |

## Interpretations

| ID | Interpretation |
|---|---|
| NF-04 / G-03 | NF-04 refers to the dialogue with the user: the agent talks in the user's language. Project documents use the language set in the project's `CLAUDE.md`, otherwise the user's language. |
| ANF-02.3 / G-03 | AC IDs are `F<nn>-AC<nn>` (acceptance criterion); status values and file names are English equivalents of the required ones. |
| ANF-04.3 / G-01 | Tasks for the user are marked `[User]`. |
| ANF-01.3 | Status lives only in the index, because the spec must not contain a status (ANF-02.2). |
| ANF-02.2 / ANF-09.1 | For size "medium" the architecture is the last section of the spec file; only that section may contain technology. |
| ANF-03.4 / G-01 | "User only" examples are generic (DNS, dashboards, secrets, auth/reverse proxy). |
| ANF-06.1 / ANF-06.3 | The verifier is read-only and returns the report as text; the controlling session stores it unchanged. |
| ANF-06.4 | The dispatch additionally names the ACs to verify, so follow-up runs check only the affected ACs. |
| ANF-05.2 / ANF-07.1 / G-04 | The spec-freeze hook only asks the user before a spec of a feature `in-build` is edited. It enforces ANF-05.2 and adds no project permission rules; the guardrail check of ANF-07.1 is unchanged. |
| ANF-06.1 / G-04 | The verifier gets no Bash (not even restricted to `git diff`/`git log`): subagent `tools` cannot restrict Bash to commands, and a frontmatter hook would fail open if it does not load. Read-only has priority. |
| ANF-08.2 / G-04 | The audit script makes the mechanical checks; it reads only and makes no network calls (NF-05). Red tests are recorded as `Red F<nn>-AC<nn>: …` so the script can find them. |
| ANF-07.1 / NF-05 | Branch protection cannot be read without a network call; the user confirms it, otherwise it is reported as "not checked". |
| NF-05 / ANF-06.1 | The skill makes no network calls. Only the verifier reads the dev instance via WebFetch (decided by the owner), so it can check against the running application. |
| NF-03 / G-01, G-02 | The example profile describes a generic stack without reference to the owner's environment. |

## Traceability ID → file/section

| ID | File / section |
|---|---|
| B-01 | `SKILL.md` introduction; `README.md` |
| B-02 | `SKILL.md` phases 1–4 (Superpowers references); `references/specification.md` §2; `references/architecture.md` §2; `references/plan-and-build.md` |
| B-03 | whole structure; this table |
| ANF-01.1 | `templates/claude-md-section.md`; `SKILL.md` Project memory |
| ANF-01.2 | `templates/index.md`; `SKILL.md` Project memory |
| ANF-01.3 | `SKILL.md` Ground rules, Project memory (status); `templates/index.md` |
| ANF-01.4 | `SKILL.md` Ground rules; comments in `templates/index.md`, `templates/claude-md-section.md` |
| ANF-02.1 | `references/specification.md` §1 |
| ANF-02.2 | `templates/spec.md`; `references/specification.md` §3 |
| ANF-02.3 | `templates/spec.md`; `references/specification.md` §3; `SKILL.md` Ground rules |
| ANF-02.4 | `references/specification.md` §2; `SKILL.md` Ground rules; `evals/new-feature-starts-interview/` |
| ANF-02.5 | `references/specification.md` §4; `SKILL.md` Phase 1 |
| ANF-03.1 | `templates/architecture.md`; `references/architecture.md` §1; `references/verification.md` §5 |
| ANF-03.2 | `references/architecture.md` §2; `templates/feature-architecture.md` Coverage |
| ANF-03.3 | `references/architecture.md` §2; `templates/feature-architecture.md` Decisions |
| ANF-03.4 | `references/architecture.md` §2; `templates/feature-architecture.md` User only |
| ANF-03.5 | `references/architecture.md` §3; `SKILL.md` Phase 2 |
| ANF-04.1 | `references/plan-and-build.md` Plan; `SKILL.md` Phase 3 |
| ANF-04.2 | `references/plan-and-build.md` Plan (task size) |
| ANF-04.3 | `references/plan-and-build.md` Plan; `templates/claude-md-section.md` Document rights |
| ANF-04.4 | `references/plan-and-build.md` Plan (progress) |
| ANF-05.1 | `references/plan-and-build.md` Build (red first) |
| ANF-05.2 | `references/plan-and-build.md` Build (spec frozen); `hooks/hooks.json`, `hooks/spec-freeze.sh` |
| ANF-05.3 | `references/plan-and-build.md` Build (halt points); `templates/claude-md-section.md` Workflow |
| ANF-05.4 | `references/plan-and-build.md` Build (check the check) |
| ANF-05.5 | `references/plan-and-build.md` Build (only the controlling session) |
| ANF-06.1 | `agents/verifier.md` (tools, `omitClaudeMd`, inputs); `references/verification.md` §2 |
| ANF-06.2 | `agents/verifier.md` Procedure; `templates/verification-report.md` |
| ANF-06.3 | `agents/verifier.md` Procedure/Output; `templates/verification-report.md`; `references/verification.md` §3 |
| ANF-06.4 | `agents/verifier.md` Rules; `references/verification.md` §4 |
| ANF-06.5 | `references/verification.md` §5; `SKILL.md` Phase 5 |
| ANF-07.1 | `references/setup-and-maintenance.md` §1–2; `skills/setup/SKILL.md` |
| ANF-07.2 | `references/setup-and-maintenance.md` §2 |
| ANF-08.1 | `references/setup-and-maintenance.md` §3; `SKILL.md` Entry; `skills/status/SKILL.md`; `evals/status-query/` |
| ANF-08.2 | `references/setup-and-maintenance.md` §4; `SKILL.md` Entry; `scripts/audit.sh`; `skills/audit/SKILL.md` |
| ANF-08.3 | `SKILL.md` Ground rules; `README.md` Usage |
| ANF-09.1 | `SKILL.md` Size class; `evals/small-request-no-new-spec/` (AB-04) |
| ANF-09.2 | `SKILL.md` Overengineering brake 1; `agents/verifier.md` step 5; `templates/verification-report.md` Extras |
| ANF-09.3 | `SKILL.md` Overengineering brake 2; `references/architecture.md` §2 |
| ANF-09.4 | `SKILL.md` Overengineering brake 3; `references/plan-and-build.md` Build (completion) |
| ANF-09.5 | `SKILL.md` Overengineering brake 4 |
| NF-01 | `.claude-plugin/plugin.json` (incl. `icon` → `assets/icon.png`, `version`), `.claude-plugin/marketplace.json`, `agents/verifier.md`; `README.md` Installation; `skills/feature-flow/README.md` |
| NF-02 | `SKILL.md` with links to `references/` and `templates/` |
| NF-03 | `references/example-profile.md` |
| NF-04 | `SKILL.md` Ground rules (language) |
| NF-05 | no network calls; `scripts/audit.sh` and `hooks/spec-freeze.sh` read local files only; `references/setup-and-maintenance.md` §2; `agents/verifier.md` Rules (no secrets) |
| G-01, G-02, G-03 | all files |
| G-04 | `assets/icon.png`, `evals/`, `.gitignore` (eval results), `scripts/audit.sh`, `hooks/`, `skills/setup`, `skills/status`, `skills/audit`, `templates/architecture.md`, `skills/feature-flow/README.md` |
| G-05 | `.claude-plugin/plugin.json` `version`; `README.md` Installation |
| G-06 | `README.md` Versioning |
