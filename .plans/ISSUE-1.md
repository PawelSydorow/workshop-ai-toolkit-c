# Plan: ISSUE-1 – rez-plan: open questions instead of guessing

## Scope
Change only `plugins/rezerwo-skills/skills/rez-plan/SKILL.md` so that the skill (1) records every
ambiguity in the ticket as an open question with the assumption the plan takes until it is answered,
(2) checks whether the data model has the fields the acceptance criteria need and turns a missing
field into a plan step, and (3) maps each acceptance criterion (K1, K2, K3…) to at least one test.
We deliberately leave `evals/cases.yaml`, `rez-plan-review/SKILL.md` and other skills unchanged,
so the CI eval compares `main` and the PR on the same cases.

## Files to change
- `plugins/rezerwo-skills/skills/rez-plan/SKILL.md` – new step in `## Steps`, new `## Open questions`
  section in the file format, criterion → test mapping in the `## Tests` template, matching rules.

## Steps
1. In `## Steps`, after step 4 ("Find the places in the code…"), add a step: compare the acceptance
   criteria with the data model (entities, records, DB schema) the change touches; for every field a
   criterion needs but the model lacks (e.g. a booking creation date), add a plan step that introduces
   it (field, migration/default for existing data, where it is set). Renumber the following step.
2. In the same list, add a step (before writing the plan): list everything the ticket does not define
   (e.g. what "week" means – calendar or rolling 7 days, which time zone; how an existing special case
   such as a 0% refund rule interacts with the new rule). Do not silently pick an answer.
3. In `## File format`, add a section `## Open questions` between `## Risks` and the end of the
   template, with the item shape: `- Q: <question> – Assumption: <what the plan does until answered>`,
   and the line `- None` when there are no ambiguities.
4. In `## File format`, change the `## Tests` template to reference criteria, e.g.
   `- K1 – <test name> – input … → expected …`, so every criterion ID from the ticket appears at least once.
5. In `## Rules`, add three short rules: every ambiguity goes to `## Open questions` with an assumption,
   and steps follow that assumption; every acceptance criterion (K1, K2, K3…) has at least one concrete
   test; if the ticket has no numbered criteria, number them K1, K2… in the order they appear.
6. Run `npm run lint` and check that `rez-plan` has no findings and `SKILL.md` stays well below
   500 lines.

## Tests
- K1 (Open questions section) – `npm run lint` passes for `plugins/rezerwo-skills/skills/rez-plan`;
  manual read: the format template contains `## Open questions` with the Q/Assumption item shape.
  In CI eval, `plan-weekly-limit` rubric "notices the week is not defined…" scores 2.
- K2 (data model check) – manual read: `## Steps` contains the data-model step with a missing field
  → plan step instruction. In CI eval, `plan-cooling-off` rubric "notices Booking has no creation date
  and plans to add it" scores 2.
- K3 (criterion → test mapping) – manual read: `## Tests` template uses `K1 – …`. In CI eval, the
  regex check `K1[\s\S]*K2[\s\S]*K3` passes in both `plan-cooling-off` and `plan-weekly-limit`, and
  the rubric "every acceptance criterion has at least one concrete test" scores 2.
- Regression – existing checks `## Scope`, `## Steps`, `## Tests`, `## Risks`, `## Files to change`
  still pass (section names unchanged).
- Cost – compare eval cost of the two cases with `main` in the PR comment (done by the user after
  opening the PR; not run locally, evals cost money).

## Risks
- Longer skill → higher cost per run, as the ticket asks to compare. Keep additions to roughly 15 lines.
- `rez-plan-review` checks for sections "Scope, Files to change, Steps, Tests, Risks" and does not know
  `## Open questions`; it should not flag it as an error, but it will not review it either. Out of scope
  here – a follow-up ticket can add it to `rez-plan-review`.
- The model may turn every detail into a question; the rule asks only for things the ticket does not
  define, and each question must carry an assumption so the plan stays implementable.
- Eval results from one run per variant are noisy (±1–2 points); judge the trend, not a single score.
