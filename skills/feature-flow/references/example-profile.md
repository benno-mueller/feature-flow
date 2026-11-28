# Example profile

The skill is stack-independent. This profile only shows how the placeholders in the `CLAUDE.md` section can be filled for a typical project; take nothing from it that the project does not actually use.

**Static website with a Node build and a CI-guarded main branch**

| Placeholder | Example |
|---|---|
| Stack | static site generator (e.g. Astro), Node version pinned in `.nvmrc` |
| Start / Test / Build | `npm run dev` / `npm test` / `npm run build` |
| Required check before merge | CI job running `npm ci`, `npm run build`, `npm run check` |
| Safe halt point | feature branch → PR → auto-merge on green required check |
| Dev instance for verification | deployed automatically after merge to a dev address |
| Release / live deploy | date tag `vYYYY.MM.DD`, set by the user only, triggers the live deploy |
| Guardrails | `.claude/settings.json` per repository; branch protection on `main`, force push disabled |

For this profile, "check the check" (plan-and-build.md) means: the CI log shows a test count above 0, and `npm run build` is part of the required job.
