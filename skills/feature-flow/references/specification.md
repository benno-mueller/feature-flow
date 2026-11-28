# Specification

The spec describes **what** a feature does for whom, not how it is built. It is the yardstick for plan, tests and verification, so every criterion must be answerable with yes or no without interpretation.

## 1 Assign the feature

1. Read `docs/features/INDEX.md` and the specs of features that might fit.
2. If the request belongs to an existing feature, extend that spec. New ACs get the next free number; existing ACs keep their IDs.
3. If the assignment is unclear, ask the user with your recommendation ("belongs to F03 because …").
4. Only a genuinely new feature gets the next free number `F<nn>` and the file `docs/features/F<nn>-<name>.md` (`<name>` short, lowercase, hyphens).

One spec per feature keeps the chain requirement → test → report in one place. Scattered specs produce contradictions.

## 2 Interview

Use the conversation technique of `superpowers:brainstorming` with these deviations:

- **One question per round** via AskUserQuestion, each with one option marked "(Recommended)". Several questions at once lead to hasty answers.
- **No technical questions.** Solution approaches belong in the architecture, not in the spec.
- **Invent nothing.** Whatever the user has not said and you cannot verify in the project goes under "Open questions", not into a criterion.
- Ask only until the mandatory sections hold. Better to leave a question open than to go ten rounds.
- **Output and handoff:** write the spec to `docs/features/` from the template, not as a design document under `docs/superpowers/specs/`. End with the approval question, not with a direct handoff to `superpowers:writing-plans`.

## 3 Content

Mandatory sections are in [../templates/spec.md](../templates/spec.md). Not allowed in the spec: technology, code, file names, status, dates. Status lives in the index, dates in Git.

Acceptance criteria:

- ID `F<nn>-AC<nn>`, stable, never renumbered; dropped ACs stay with the note `dropped`.
- Pattern: **Given (starting point) → When (action) → Then (expected result)**.
- Individually verifiable: one result per AC. If a criterion joins two results with "and", split it.
- Observable: what does the user see or receive? Replace words like "fast", "intuitive" or "correct" with verifiable statements, or turn them into an open question.

## 4 Approval

1. Create or update the index entry with status `idea`.
2. Summarise the ACs and open questions in a few lines and ask: "Do you approve spec F<nn>?"
3. Set `spec-approved` only after an explicit yes. On change requests, revise and ask again.

Open questions may remain at approval if the user decides so. They are not silently answered; they stay open until the user resolves them.
