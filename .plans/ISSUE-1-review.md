# Plan review: ISSUE-1

Verdict: ready

## Findings
- [minor] Plan steps 1 and 2 overlap and the numbering is unclear: step 1 says the following step "becomes 6", but step 2 may also add a step ("or extend step 2"), which would make it 7. Fix: decide now – extend the existing "Read the whole ticket" step with the ambiguity list, add only one new step (data-model check), and state the final numbering.
- [minor] The `description` in the `rez-plan` frontmatter lists "scope, files, steps, tests, risks". Consider whether to add "open questions"; if not, say so in the plan. Keep it under 1024 characters either way (`scripts/lint-skill.mjs`).
- [minor] The ticket's "Jak sprawdzić" mentions the branch `skill/<name>-rez-plan`; the plan does not mention it. Add a note that branch and PR belong to the user (not part of the implementation steps).

## What is good
- All sections are present; the one file to change exists (`plugins/rezerwo-skills/skills/rez-plan/SKILL.md`) and every cited script and eval case exists.
- All three "Do zrobienia" items of the ticket map to a step (data-model check -> 1, Open questions -> 3, criterion -> test mapping -> 4).
- Scope is tight: it leaves `evals/cases.yaml` untouched, so CI does not flag "changed cases" and the comparison with `main` stays valid.
- Tests are concrete: the lint output format matches `scripts/lint-skill.mjs`, and both eval cases are named with expected results.
- Risks cover eval cost, invented questions and step renumbering.
