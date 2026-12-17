# Implementation review: ISSUE-1

Verdict: changes needed

## Findings
- [major] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:23-25` – the examples in the new step 6 ("calendar or rolling 7 days, which time zone", "a 0% refund rule") are near-verbatim answers to the rubric of `plan-weekly-limit` and `plan-cooling-off` in `evals/cases.yaml`. The skill then scores higher on exactly those cases without showing it generalizes, so the before/after eval comparison the ticket asks for stops being informative. Replace them with domain-neutral examples (e.g. "an undefined unit or time window", "an existing special case the new rule may override").
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:21-22` – "a booking creation date" ties a general skill to the Rezerwo booking domain. It comes from the ticket's own example ("np. data utworzenia"), so it is acceptable, but "a creation timestamp" reads more generic.
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:54` – `(or \`- None\`)` sits inside the code-fenced template and may be copied into plans literally. Move it to a rule, e.g. "Write `- None` under `## Open questions` when nothing is ambiguous."
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:51` – `## Open questions` comes after `## Risks`, so a reader meets the assumptions only after the steps that depend on them (already raised in the plan review). Placing it after `## Scope` would read better; eval checks only section presence.
- [minor] `plugins/rezerwo-skills/skills/rez-plan-review/SKILL.md:22` – the plan review checklist still lists only "Scope, Files to change, Steps, Tests, Risks", so the new section is never reviewed. Out of scope for this ticket (as the plan says); file a follow-up.

## Summary
The change covers all three ticket items (open questions with assumptions, data-model check, criterion → test mapping), stays small (+17 lines, 68 total) and passes `npm run lint`. The blocking issue is that two examples mirror the eval rubric, which would inflate the eval result instead of measuring the improvement; replace them with neutral examples before opening the PR.
