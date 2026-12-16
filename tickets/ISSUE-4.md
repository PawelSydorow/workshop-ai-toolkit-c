# ISSUE-4: Nowy skill: commit-message (Conventional Commits z diffu)

GitHub: https://github.com/jploskonka/workshop-ai-toolkit-c/issues/4

## Cel
Nowy skill, który z diffu pisze wiadomość commita w formacie Conventional Commits. Pokazuje drugi tryb evala: nowy skill jest porównywany z modelem bez skilla.

## Do zrobienia
1. `plugins/rezerwo-skills/skills/commit-message/SKILL.md`:
   - `name: commit-message`, `description` mówi, kiedy go użyć (prośba o wiadomość commita, opis commita, „zacommituj z dobrym opisem”)
   - `allowed-tools: Read, Grep, Glob` (bez Bash: skill nie uruchamia gita)
   - format: `typ(obszar): temat` do 72 znaków, w treści „dlaczego”, `BREAKING CHANGE:` gdy dotyczy
2. `plugins/rezerwo-skills/skills/commit-message/evals/cases.yaml`: 2-3 przypadki (wymóg lintu) na fixture `mini-app` z istniejącym `setup: impl-t201` / `impl-t202` (mają `changes.diff`). Przykładowe checki: regex `^(feat|fix|refactor)(\(.+\))?: .{1,72}$` z flagą `m`; rubryka: „opisuje, dlaczego, a nie tylko co”, „nie wymyśla zmian spoza diffu”.
3. Link do specyfikacji tylko z hosta z listy lintu (`www.conventionalcommits.org` jest dozwolony).

## Jak sprawdzić
1. `npm run lint`
2. PR do `main` z gałęzi `skill/<twoje-imie>-commit-message`
3. Komentarz CI w PR-ze (eval uruchamia się automatycznie): wynik ze skillem vs bez skilla, koszt i czy skill się uruchomił.
