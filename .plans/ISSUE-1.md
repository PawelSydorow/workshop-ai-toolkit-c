# Plan: ISSUE-1 – rez-plan: open questions instead of guessing

## Scope
Change only `plugins/rezerwo-skills/skills/rez-plan/SKILL.md`: add an `## Open questions` section to the plan format, a step that checks the data model against the acceptance criteria, and a criterion -> test mapping (K1, K2, K3...) in `## Tests`. We deliberately leave out `evals/cases.yaml` (it already expects this behaviour; changing it would flag the PR as "changed cases"), the fixtures, the scripts and the other `rez-*` skills.

## Files to change
- `plugins/rezerwo-skills/skills/rez-plan/SKILL.md` – new workflow step, new `## Open questions` section in the file format, changed `## Tests` format, new rules.

## Steps
1. In `## Steps`, insert a new step after "Find the places in the code": check that the data model has the fields the acceptance criteria need (e.g. a creation date for a "within 24 h" rule). A missing field becomes an explicit step in the plan's `## Steps`. Renumber the following step (save the plan becomes 6).
2. In `## Steps`, add a step (or extend step 2) to list every ambiguity the ticket leaves open (undefined terms, unspecified edge cases, behaviour that current code contradicts), e.g. "week = calendar week or 7 days, which time zone".
3. In `## File format`, add `## Open questions` after `## Scope`: each item is `Q<n>: <question>` plus `Assumption: <what the plan assumes until answered>`. If there are none, write "None".
4. In `## File format`, change `## Tests` to map criteria to tests: `- K1 -> <test name> – input and expected result`, every criterion has at least one test.
5. In `## Rules`, add: never silently pick an answer to an ambiguity – put it in `## Open questions` with the assumption, and make the steps follow that assumption.
6. Keep the file well under 500 lines and without new URLs, shell commands or frontmatter fields.
7. Run `npm run lint` and check that `rez-plan` still passes.

## Tests
- Lint – `npm run lint` exits 0 and prints `✔ rez-plan: pass`.
- Eval `plan-weekly-limit` (CI, T-202) – plan has `## Open questions` with the week definition (calendar vs 7 days, time zone) plus an assumption; `## Tests` maps K1, K2, K3 to tests; K2 test excludes cancelled bookings.
- Eval `plan-cooling-off` (CI, T-201) – plan adds a creation-date field to `Booking` as a step; `## Open questions` covers corporate bookings with 0% refund; K1, K2, K3 each have a test.
- Compare score and cost of both cases with `main` in the CI comment; a longer skill must not cost noticeably more for no score gain.

## Risks
- Longer skill raises eval cost – keep additions short (a few lines each).
- The model may invent trivial questions to fill the section – the rule says to list only real ambiguities and allows "None".
- Renumbering steps could break references – the skill refers to steps only in its own text; check after the edit.
- Changing `evals/cases.yaml` would hide regressions – do not touch it.
