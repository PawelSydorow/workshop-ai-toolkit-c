# Implementation review: ISSUE-1

Verdict: approve

## Findings
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:17-18, 22` – the examples in the new steps ("week": calendar week or 7 days, which time zone; "a case that always returns 0%"; "creation date for a within 24 h rule") repeat the eval rubric for T-201 and T-202 almost word for word. The eval then rewards the skill for remembering the fixture, not for the behaviour, and the reviewer of the PR may read the gain as overfitting. Suggestion: use examples from outside the fixture (e.g. "month": calendar month or 30 days; a field that is never filled in).
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:35-37` – the `## Open questions` template has a third bullet "(write "None" ...)" inside the format block. A model may copy it as content. Suggestion: move this hint to `## Rules` or to a line under the block.
- [minor] `plugins/rezerwo-skills/skills/rez-plan/SKILL.md:48-50` – the K1/K2/K3 mapping is shown for exactly three criteria. A ticket with two or five criteria may get a plan that copies the template. Suggestion: write `- K<n> -> test name – ...` once and say "one line per criterion".
- [minor] The change is verified only by `npm run lint` (passes: `✔ rez-plan: pass`). The behaviour itself is checked only by the CI eval after the PR; compare the score and cost of `plan-cooling-off` and `plan-weekly-limit` with `main`, as the ticket says.

## Summary
The change does what the ticket asks: a new `## Open questions` section, a data-model check step and a criterion -> test mapping, all in `SKILL.md`, which stays far below 500 lines. The review findings from the plan review are addressed (one new step, ambiguity list in the ticket-reading step, `description` unchanged). Only minor wording improvements remain; none block the merge.
