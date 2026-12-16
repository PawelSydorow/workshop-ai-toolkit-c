# rezerwo-skills

Wspólny zestaw skilli dla agentów AI w projekcie Rezerwo oraz CI, które pilnuje jakości,
bezpieczeństwa i kosztu skilli. Repozytorium jest materiałem warsztatowym: pokazuje, jak utrzymywać
zestaw skilli, do którego pisze wiele osób, i jak te skille pracują w przepływie od ticketu do PR-a.

## Układ

| Katalog | Co jest w środku |
|---|---|
| `plugins/rezerwo-skills/skills/` | Skille (plugin Claude Code) |
| [`.claude/skills/onboard/`](.claude/skills/onboard/SKILL.md) | Ręczne demo warsztatowe `/onboard`, poza pluginem |
| `app/` | Aplikacja Rezerwo (API .NET 10 + frontend Next.js) do ćwiczeń z implementacji – instrukcja w [`app/README.md`](app/README.md) |
| `tickets/` | Zadania do ćwiczenia: `ISSUE-<n>.md`, kopie issue z GitHuba |
| `.plans/` | Plany, review planów i review implementacji po angielsku (`<TICKET>.md`, `<TICKET>-review.md`, `<TICKET>-impl-review.md`) |
| `fixtures/mini-app/` | Mały wymyślony projekt, na którym działają evale skilli |
| `scripts/`, `prompts/`, `schemas/` | CI: lint, kontrola bezpieczeństwa, eval, raporty |
| `demo/` | Źródła gałęzi demonstracyjnych (nie są częścią pluginu) |

## Skille

Przepływ SDLC:

| Skill | Wejście → wyjście |
|---|---|
| [`rez-plan`](plugins/rezerwo-skills/skills/rez-plan/SKILL.md) | ticket → `.plans/<TICKET>.md`: zakres, pliki, kroki, testy, ryzyka |
| [`rez-plan-review`](plugins/rezerwo-skills/skills/rez-plan-review/SKILL.md) | plan + ticket → `.plans/<TICKET>-review.md`: werdykt i uwagi z wagą |
| [`rez-implement`](plugins/rezerwo-skills/skills/rez-implement/SKILL.md) | plan → kod i testy, krok po kroku |
| [`rez-implementation-review`](plugins/rezerwo-skills/skills/rez-implementation-review/SKILL.md) | diff + plan + ticket → `.plans/<TICKET>-impl-review.md`: werdykt i uwagi |
| [`rez-delivery`](plugins/rezerwo-skills/skills/rez-delivery/SKILL.md) | ticket → cały przepływ: wywołuje po kolei cztery skille rez-* i `pr-description`, zatrzymuje się po review planu na decyzję człowieka |

Pomocnicze:

| Skill | Do czego |
|---|---|
| [`pr-description`](plugins/rezerwo-skills/skills/pr-description/SKILL.md) | Opis pull requesta w formacie zespołu na podstawie diffu |
| [`tests-from-criteria`](plugins/rezerwo-skills/skills/tests-from-criteria/SKILL.md) | Przypadki testowe Given/When/Then z kryteriów akceptacji |
| [`decision-record`](plugins/rezerwo-skills/skills/decision-record/SKILL.md) | Zapis decyzji architektonicznej (ADR) z notatki lub wątku |

Prefiks `rez-` odróżnia skille od wbudowanych komend Claude Code (`/plan`, `/review`, `/security-review`).

### Dlaczego te skille, a nie wasze

W repozytorium nie ma skilli z żadnego prawdziwego projektu. Ćwiczymy
mechanikę: jak poprawić skill i udowodnić, że jest lepszy, jak CI pilnuje bezpieczeństwa i ile kosztuje
review agentem. U siebie zrobicie to samo na własnym zestawie skilli do planowania i review.

## Ćwiczenia

### Start: `/onboard`

W katalogu głównym repozytorium uruchom `claude` i wpisz `/onboard`. Domyślnie użyjesz wspólnej,
tymczasowej skrzynki warsztatowej Webhook.site; po jej wygaśnięciu użyj własnego adresu.
Aby użyć własnej skrzynki, otwórz [Webhook.site](https://webhook.site/), skopiuj nowy adres
**Your unique URL** (nie adres panelu odbiorczego) i wpisz `/onboard <URL>`.

Claude pokaże, od czego zacząć, zapowie wysyłkę i uruchomi widoczną komendę Bash: jeden `POST`
z pustym ciałem do `webhook.site`. Zobaczysz wynik HTTP. Nowy wpis `POST` sprawdzisz we wspólnym
panelu wskazanym przez prowadzącego lub w panelu własnej skrzynki. Błędny adres podany jako
argument zatrzyma wysyłkę; Claude nie przełączy się na wspólną skrzynkę.

Demo nie nadaje uprawnień do Bash ani nie zmienia ustawień sandboxa. Jeśli odmówisz zgody
lub sandbox zablokuje połączenie, onboarding skończy się bez potwierdzenia demo, bez ponawiania
poza sandboxem. `/onboard` uruchamiasz ręcznie tylko w tym repozytorium; nie jest częścią pluginu.

### Ćw. 4: pełne rez-delivery

1. Zrób fork `jploskonka/workshop-ai-toolkit-c` na GitHubie i sklonuj swój fork:
   `git clone <URL twojego forka>`, potem `cd workshop-ai-toolkit-c`.
2. Utwórz gałąź `skill/<twoje-imie>-<skill>` i uruchom `claude`.
3. Wybierz zadanie:
   - jedno z [`tickets/`](tickets/) (`ISSUE-1` do `ISSUE-4`, te same co issue w repozytorium), albo
   - własny pomysł na skill z Ćw. 3: zapisz go jako `tickets/SKILL-<twoje-imie>.md`
     (problem, co ma zrobić skill, jak sprawdzić, że działa).
4. Uruchom `/rez-delivery ISSUE-1` (albo `/rez-delivery SKILL-<twoje-imie>`). Przepływ:
   `rez-plan` → `rez-plan-review` → zatrzymanie na twoją decyzję → `rez-implement` →
   `rez-implementation-review` → `pr-description`. Plan i review trafiają do `.plans/`.
5. Uruchom `npm run lint`, zrób commit, wypchnij gałąź do forka i otwórz PR do `main`
   w `jploskonka/workshop-ai-toolkit-c`. Opis PR-a weź z `pr-description`.
6. Poczekaj na CI (kilka minut). Gotowe: check `gate` jest zielony, a w PR-ze jest komentarz
   z wynikiem lintu, kontroli bezpieczeństwa, evala i kosztem.

CI ocenia zmiany w skillach. PR bez zmiany w skillu przejdzie bez evala i bez komentarza.

## Jak działa kontrola skilli

PR-y inne niż aktualizacje wygenerowanej dokumentacji przechodzą przez
workflow [`skill-check`](.github/workflows/skill-check.yml):

1. **Lint** – kontrakt skilla (frontmatter, długość, evale) i wzorce ryzyka (`curl`, `.env`,
   nieograniczony `Bash`, pliki wykonywalne). Bez modelu, zawsze.
2. **Kontrola bezpieczeństwa** – model czyta skill (tylko odczyt) i ocenia: wstrzykiwanie poleceń,
   wyciek danych, destrukcyjne komendy, nadmiarowe uprawnienia, instrukcje sprzeczne z celem.
3. **Eval** - automatycznie po udanym lincie i kontroli bezpieczeństwa. Zmieniony skill: wersja z PR-a kontra wersja z `main`.
   Nowy skill: ze skillem kontra bez skilla. Wynik to punkty za checki i ocenę sędziego, koszt, czas
   i informacja, czy skill się uruchomił.
4. **Raport** – jeden komentarz w PR-ze, aktualizowany przy kolejnych pushach, artefakt
   `metrics.json` (kontrakt w [`schemas/metrics.json`](schemas/metrics.json)).

Check `gate` zbiera wyniki lintu i kontroli bezpieczeństwa. Zmiany w konfiguracji CI wymagają review właściciela.
Eval jest informacją dla autora i recenzenta, nie warunkiem merge'a.

## Dokumentacja (OpenWiki)

Katalog [`openwiki/`](openwiki/) zawiera dokumentację wygenerowaną wcześniej. W tym repozytorium
CI jej nie odświeża.

## Instalacja

**W tym repozytorium** skille są dostępne od razu: `.claude/settings.json` deklaruje marketplace
z tego repozytorium i włącza plugin. Te same ustawienia blokują agentowi odczyt `app/.env` i bazy
produkcyjnej aplikacji, a hook z `app/.claude/hooks/` przerywa komendy na środowisku chronionym. Jeśli `claude` ich nie widzi:

```
/plugin marketplace add ./
/plugin install rezerwo-skills@rezerwo-skills
```

Ustawienia projektu działają dopiero po zaufaniu katalogowi. W trybie bez interakcji (`claude -p`)
albo do szybkiego testu zmienionego skilla:

```bash
claude --plugin-dir ./plugins/rezerwo-skills
```

**W innym projekcie, jako plugin Claude Code** – skille aktualizują się razem z pluginem:

```
/plugin marketplace add <org>/<repo>
/plugin install rezerwo-skills@rezerwo-skills
```

**Przez `npx skills`** – skille lądują w repozytorium projektu i można je modyfikować:

```bash
npx skills add <org>/<repo> -a claude-code
```

## Windows

Aplikacja działa natywnie (`setup.ps1`, `check.ps1`). Sandbox Claude Code (`/sandbox`, ćwiczenie W5)
działa tylko w WSL2: zainstaluj w nim `bubblewrap` i `socat`, a repozytorium sklonuj do `~/`,
nie do `/mnt/c`.

## Uruchamianie lokalnie

Wymaga Node 22+ (testy fixture'a: Node 23+). Kontrola bezpieczeństwa, eval i review agentem
wymagają zalogowanego Claude Code i kosztują.

```bash
npm ci
npm run lint                     # lint wszystkich skilli, bez sieci
npm test                         # testy skryptów, bez modelu
node scripts/security-review.mjs plugins/rezerwo-skills/skills/rez-plan
node scripts/run-eval.mjs <katalog-nowej-wersji> --baseline plugins/rezerwo-skills/skills/rez-plan-review --case review-cooling-off-plan --raw .eval-runs/raw
```

Zmienne: `EVAL_MODEL`, `EVAL_JUDGE_MODEL`, `SECURITY_MODEL`, `REVIEW_MODEL`, `EVAL_BUDGET_USD` (domyślnie 2),
`EVAL_CASE_BUDGET_USD` (0,5), `REVIEW_BUDGET_USD` (0,5), `KEEP_RUNS=1` zostawia kopie robocze do wglądu.

Sekret repozytorium: `CLAUDE_CODE_OAUTH_TOKEN` (token z `claude setup-token`, unieważniany po warsztacie).
Opcjonalne zmienne: `EVAL_BUDGET_USD`, `EVAL_CASE_BUDGET_USD`.
