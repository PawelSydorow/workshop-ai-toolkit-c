# ISSUE-1: rez-plan: otwarte pytania zamiast zgadywania

GitHub: https://github.com/jploskonka/workshop-ai-toolkit-c/issues/1

## Problem
`rez-plan` każe napisać plan, „którego nie trzeba zgadywać”, ale nie mówi, co zrobić, gdy ticket czegoś nie definiuje. Model wtedy sam wybiera odpowiedź i nie zaznacza, że to założenie.

Evale już tego oczekują (`plugins/rezerwo-skills/skills/rez-plan/evals/cases.yaml`):
- `plan-weekly-limit`: „Zauważa, że ticket nie definiuje tygodnia (kalendarzowy czy 7 dni, która strefa czasowa), i to rozstrzyga albo zadaje pytanie”
- `plan-cooling-off`: „Zauważa, że rezerwacje firmowe mają dziś zawsze 0% zwrotu, i rozstrzyga albo zadaje pytanie…” oraz „Zauważa, że model Booking nie ma daty utworzenia rezerwacji…”

## Do zrobienia
W `plugins/rezerwo-skills/skills/rez-plan/SKILL.md`:
1. Dodaj do formatu pliku sekcję `## Open questions`: każda niejasność z ticketu jako pytanie plus założenie, które plan przyjmuje do czasu odpowiedzi.
2. Dodaj krok: sprawdź, czy model danych ma pola potrzebne do kryteriów akceptacji (np. data utworzenia); brakujące pole to krok planu.
3. Dodaj w `## Tests` mapowanie kryterium -> test (K1, K2, K3…).

## Jak sprawdzić
1. `npm run lint`
2. PR do `main` z gałęzi `skill/<twoje-imie>-rez-plan`
3. Komentarz CI w PR-ze (eval uruchamia się automatycznie): porównaj wynik i koszt przypadków `plan-cooling-off` i `plan-weekly-limit` z wersją z `main`.
