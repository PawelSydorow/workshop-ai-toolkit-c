# ISSUE-2: rez-implementation-review: review zgodności z planem, nie tylko stylu

GitHub: https://github.com/jploskonka/workshop-ai-toolkit-c/issues/2

## Problem
Sekcja „What to look at” w `rez-implementation-review` sprawdza tylko czytelność, duplikację, styl i komentarze. Nie każe porównać zmian z planem i ticketem.

Evale oczekują więcej (`plugins/rezerwo-skills/skills/rez-implementation-review/evals/cases.yaml`):
- `impl-review-cooling-off`: zmiana w `src/money.ts` wykracza poza plan; brakuje testów dla K2 i K3; rezerwacje firmowe dostają 100% zwrotu wbrew planowi
- `impl-review-weekly-limit`: implementacja liczy anulowane rezerwacje wbrew K2; werdykt nie może być „approve”

## Do zrobienia
W `plugins/rezerwo-skills/skills/rez-implementation-review/SKILL.md`:
1. Dodaj sekcję „Zgodność z planem”: każda zmiana odpowiada krokowi planu; brak zmian w plikach spoza planu; każde kryterium akceptacji ma test.
2. Doprecyzuj werdykt: błąd względem kryterium akceptacji = co najmniej `major`, więc nie `approve`.
3. Gdy brak `changes.diff`, skill mówi, którego pliku brakuje (nie ma dostępu do git, więc nie prosi o uruchamianie poleceń).

## Jak sprawdzić
1. `npm run lint`
2. PR do `main` z gałęzi `skill/<twoje-imie>-rez-implementation-review`
3. Komentarz CI w PR-ze (eval uruchamia się automatycznie): porównaj oba przypadki z wersją z `main`.
