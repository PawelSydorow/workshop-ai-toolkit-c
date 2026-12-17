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
2. Read the whole ticket.
3. Read `AGENTS.md` or `README.md` of the directory the change touches.
4. Find the places in the code that need to change. Read them before putting them in the plan.
5. List the acceptance criteria and number them K1, K2, K3… if the ticket does not. For each one,
   check that the data model (entities, fields, stored values) has what is needed to evaluate it,
   e.g. a creation date. A missing field becomes a step of the plan: the field, its value for
   existing records, and where it is set.
6. Note everything the ticket leaves undefined (units, time zones, period boundaries, special
   cases of existing rules) and how the current code behaves there. Do not silently choose an
   answer: each gap goes to `## Open questions` with the assumption the plan takes.
7. Write the plan and save it to `.plans/<ID>.md` in the repository root
   (create `.plans/` if it does not exist). Overwrite an existing file.

## File format

```
# Plan: <ID> – <ticket title>

## Scope
2–4 sentences: what we change and what we deliberately leave out.

## Open questions
- Q1: <question the ticket leaves open> – Assumption: <what the plan does until it is answered>
(Write "None." if the ticket defines everything.)

## Files to change
- `path/to/file` – what changes in it

## Steps
1. A small step after which the code still builds.
2. ...

## Tests
- K1: test name – input: …; expected: …
- K2: test name – input: …; expected: …
- extra: test name – a regression not tied to a criterion

## Risks
- what can go wrong and how to limit it
```

## Rules

- Use real paths of files that exist in the repository, and real function or class names.
- One step is one change that can be checked. At most 10 steps.
- Describe tests concretely: input data and expected result.
- Every acceptance criterion has at least one test in `## Tests`, labelled with its number.
- Every assumption in `## Open questions` is reflected in Steps or Tests, so a different answer
  shows which step changes. List only real gaps; do not invent questions.
- Do not put more than a few lines of code in the plan.

## Output

After saving the file, reply briefly: the file path and a three-sentence summary.
