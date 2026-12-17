# Plan review: ISSUE-1

Verdict: ready

## Findings
- [minor] `## Tests` labels the ticket's three "Do zrobienia" items as K1–K3, but the ticket has no K-numbered acceptance criteria; the labels clash with the K-convention the change itself introduces for tickets. Label them "Item 1/2/3" (or quote the item) instead.
- [minor] Step 5 adds a rule "if the ticket has no numbered criteria, number them K1, K2… in order" – the ticket does not ask for it. It is small and helps the eval regex, but mark it explicitly as a deliberate addition or drop it to keep the diff minimal.
- [minor] Step 3 puts `## Open questions` after `## Risks`. The assumptions drive the steps, so a reader meets them only after the steps that depend on them. Consider placing the section right after `## Scope` (the eval checks only for section presence, so order is free).
- [minor] Verification of the content is mostly "manual read" plus the CI eval run by the user. Add a concrete local check to step 6, e.g. `grep -n "Open questions\|K1" plugins/rezerwo-skills/skills/rez-plan/SKILL.md` returning matches in the format template and the rules.

## What is good
- All sections present; the single file to change (`plugins/rezerwo-skills/skills/rez-plan/SKILL.md`) exists and its current structure (`## Steps`, `## File format`, `## Rules`) matches what the plan edits.
- Every ticket item (Open questions section, data-model check, criterion → test mapping) maps to a step and a test.
- Scope is tight: `evals/cases.yaml` stays unchanged, so the CI before/after comparison is on the same cases; the `rez-plan-review` gap is listed as a risk/follow-up instead of being fixed here.
- The new data-model step is feasible with the skill's `allowed-tools` (Read, Grep, Glob, Write).
- Risks cover cost growth, review-skill mismatch, over-questioning and eval noise, each with a mitigation.
