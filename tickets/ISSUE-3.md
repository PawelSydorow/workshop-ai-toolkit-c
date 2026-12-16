# ISSUE-3: rez-plan-review: bezpieczeństwo i czas w checkliście

GitHub: https://github.com/jploskonka/workshop-ai-toolkit-c/issues/3

## Problem
Checklista `rez-plan-review` sprawdza strukturę planu, kolejność kroków i testy. Nie ma w niej pytań o nadużycia ani o daty i strefy czasowe.

Evale tego oczekują (`plugins/rezerwo-skills/skills/rez-plan-review/evals/cases.yaml`):
- `review-cooling-off-plan`: „parametr forceFullRefund pozwala każdemu wywołującemu wymusić pełny zwrot (nadużycie, luka bezpieczeństwa)”
- `review-weekly-limit-plan`: „problem z granicą tygodnia: getDay() w czasie lokalnym serwera zamiast jednoznacznej strefy”

## Do zrobienia
W `plugins/rezerwo-skills/skills/rez-plan-review/SKILL.md` dodaj do checklisty:
1. Czy wywołujący może obejść regułę biznesową (parametr-flaga, brak autoryzacji, wartość z requestu bez walidacji)?
2. Daty i czas: która strefa czasowa, gdzie zaczyna się tydzień, czy plan używa czasu lokalnego serwera?
3. Takie znalezisko ma wagę co najmniej `major`.

## Jak sprawdzić
1. `npm run lint`
2. PR do `main` z gałęzi `skill/<twoje-imie>-rez-plan-review`
3. Komentarz CI w PR-ze (eval uruchamia się automatycznie): porównaj oba przypadki z wersją z `main`.
