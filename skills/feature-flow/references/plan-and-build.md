# Plan and build

Planning and execution come from Superpowers. This file lists only the additions that keep the AC chain intact.

## Plan

Use `superpowers:writing-plans` and save the plan to `docs/features/F<nn>-plan.md`. Status `planned` once the coverage check below passes.

- **AC reference.** Every task has a line `ACs: F<nn>-AC01, F<nn>-AC02`. Tasks without an AC (e.g. setup) name the task they enable.
- **Coverage check before the build.** Every non-dropped AC appears in at least one task. Report gaps to the user and close them before starting.
- **Task size.** One task = one safe halt point (e.g. one PR), 1–3 ACs, a few files. Large enough to be worth a halt point, small enough to fit into a fresh context. No micro tasks.
- **`[User]` tasks.** Mark tasks for the user with `[User]` (e.g. from the architecture's "User only" list). Do not build them and do not tick them; the user ticks them.
- **Progress lives in the plan.** Tick tasks and record the red-test evidence directly in the plan, so a new chat can continue without asking. Superpowers' working files (e.g. under `.superpowers/`) are not a substitute.

## Build

Use `superpowers:subagent-driven-development` (or `superpowers:executing-plans`) with `superpowers:test-driven-development`. Status `in-build`.

- **Red first, recorded.** For every AC there is at least one test whose failure before implementation is recorded in the plan under its task as `Red F<nn>-AC<nn>: <test name> – <short failing output or commit hash>`. The audit script looks for exactly this form. Without that line the AC counts as untested.
- **Spec frozen.** Do not change the spec during the build. If it does not fit reality, stop and present the user a concrete change question: AC ID, current wording, proposed wording, reason. Continue only after the answer; then update spec, plan and, if needed, architecture.
- **Safe halt points** follow the project's workflow from `CLAUDE.md` (e.g. one PR per task or task group with a green required check). Never leave a task half-done between halt points.
- **Check the check.** At each halt point verify in the check output that tests actually ran (count > 0) and that the production build is part of the check. If not, report it to the user as a gap; do not change CI on your own.
- **Only the controlling session marks done.** A subagent's report is a claim. The controlling session verifies it with `superpowers:verification-before-completion` and only then ticks the task in the plan.
- **Completion.** When all tasks are ticked, report the build as complete with the "deliberately not built" list (at most 5 points, see `SKILL.md`), then continue with the verification.
