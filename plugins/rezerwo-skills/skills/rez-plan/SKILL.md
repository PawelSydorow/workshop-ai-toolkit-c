---
name: rez-plan
description: Prepares an implementation plan for a ticket (scope, open questions, files, steps, tests, risks) and saves it to .plans/<TICKET>.md. Use when the user asks to plan a ticket ("zaplanuj ticket", "zrób plan do REZ-101", "plan REZ-101"), to break down an implementation, or wants a plan before writing code.
allowed-tools: Read, Grep, Glob, Write
---

# Ticket plan

Write the plan in English, even if the ticket is in Polish. Keep code identifiers and commands
in their original form. The plan must let another person (or another agent) implement the ticket
without guessing what to do and where.

## Steps

1. Find the ticket ID (e.g. `REZ-101`, `T-201`). If the user gave a path, use it. Otherwise
   find the file with Glob `**/<ID>.md` (usually `tickets/`, `app/tickets/` or `tickety/`).
2. Read the whole ticket.
3. Read `AGENTS.md` or `README.md` of the directory the change touches.
4. Find the places in the code that need to change. Read them before putting them in the plan.
5. Check that the data model (entities, database columns, DTOs) has every field the acceptance
   criteria rely on, e.g. a creation date for a rule "within 24 h of booking". A missing field
   is its own step in the plan: add the field, set it where the record is created, and decide
   what existing records get.
6. List what the ticket does not define: units, time windows and time zones, special cases
   (other customer types, existing data), and existing rules in the code that conflict with the
   new one (e.g. a customer type that always gets 0% refund). Do not pick an
   answer silently: put each item in `## Open questions` with the assumption the plan uses
   until someone answers.
7. Write the plan and save it to `.plans/<ID>.md` in the repository root
   (create `.plans/` if it does not exist). Overwrite an existing file.

## File format

```
# Plan: <ID> – <ticket title>

## Scope
2–4 sentences: what we change and what we deliberately leave out.

## Open questions
- question – Assumption: what the plan assumes until it is answered

## Files to change
- `path/to/file` – what changes in it

## Steps
1. A small step after which the code still builds.
2. ...

## Tests
- K1: test name – input data and expected result
- K2, K3: test name – one test may cover several criteria

## Risks
- what can go wrong and how to limit it
```

## Rules

- Use real paths of files that exist in the repository, and real function or class names.
- One step is one change that can be checked. At most 10 steps.
- Describe tests concretely: input data and expected result.
- If the ticket defines everything, write `None.` under `## Open questions`.
- Every acceptance criterion has at least one test. If the ticket does not number its criteria,
  number them K1, K2… in the order they appear.
- Every assumption about something the ticket does not define appears in `## Open questions`;
  steps and tests follow that assumption.
- Do not put more than a few lines of code in the plan.

## Output

After saving the file, reply briefly: the file path and a three-sentence summary.
