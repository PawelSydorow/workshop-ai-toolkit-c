---
name: rez-plan
description: Prepares an implementation plan for a ticket (scope, files, steps, tests, risks) and saves it to .plans/<TICKET>.md. Use when the user asks to plan a ticket ("zaplanuj ticket", "zrób plan do REZ-101", "plan REZ-101"), to break down an implementation, or wants a plan before writing code.
allowed-tools: Read, Grep, Glob, Write
---

# Ticket plan

Write the plan in English, even if the ticket is in Polish. Keep code identifiers and commands
in their original form. The plan must let another person (or another agent) implement the ticket
without guessing what to do and where.

## Steps

1. Find the ticket ID (e.g. `REZ-101`, `T-201`). If the user gave a path, use it. Otherwise
   find the file with Glob `**/<ID>.md` (usually `tickets/`, `app/tickets/` or `tickety/`).
2. Read the whole ticket. Note every ambiguity: a term the ticket does not define (e.g. "week":
   calendar week or 7 days, which time zone) or an edge case it does not mention.
3. Read `AGENTS.md` or `README.md` of the directory the change touches.
4. Find the places in the code that need to change. Read them before putting them in the plan.
   Also note where current behaviour contradicts the ticket (e.g. a case that always returns 0%).
5. Check that the data model has the fields the acceptance criteria need (e.g. a creation date
   for a "within 24 h" rule). A missing field is a step in the plan.
6. Write the plan and save it to `.plans/<ID>.md` in the repository root
   (create `.plans/` if it does not exist). Overwrite an existing file.

## File format

```
# Plan: <ID> – <ticket title>

## Scope
2–4 sentences: what we change and what we deliberately leave out.

## Open questions
- Q1: question about something the ticket leaves undefined.
  Assumption: what the plan assumes until the question is answered.
- (write "None" if the ticket is unambiguous)

## Files to change
- `path/to/file` – what changes in it

## Steps
1. A small step after which the code still builds.
2. ...

## Tests
- K1 -> test name – input data and expected result
- K2 -> test name – input data and expected result
- K3 -> ...

## Risks
- what can go wrong and how to limit it
```

## Rules

- Use real paths of files that exist in the repository, and real function or class names.
- One step is one change that can be checked. At most 10 steps.
- Describe tests concretely: input data and expected result. Every acceptance criterion
  (K1, K2, K3...) has at least one test.
- Never silently pick an answer to an ambiguity. Put it in `## Open questions` with the
  assumption, and make the steps follow that assumption. Do not invent questions: list only
  real gaps.
- Do not put more than a few lines of code in the plan.

## Output

After saving the file, reply briefly: the file path and a three-sentence summary.
