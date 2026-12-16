---
name: bug-report
description: Zamienia luźny opis błędu na zgłoszenie w formacie zespołu (środowisko, kroki do odtworzenia, wynik oczekiwany, wynik faktyczny), a brakujące informacje wypisuje jako pytania. Użyj, gdy użytkownik prosi o zgłoszenie błędu, bug report, „opisz buga”, „zrób zgłoszenie z tego opisu” albo wkleja wiadomość o tym, że coś nie działa, i chce z niej zgłoszenie. Nie służy do szukania przyczyny ani naprawiania błędu.
allowed-tools: Read
---

# Zgłoszenie błędu

Piszesz po polsku. Zgłoszenie ma pozwolić programiście odtworzyć błąd bez dopytywania, a jeśli
czegoś brakuje, od razu pokazać, o co trzeba zapytać zgłaszającego.

## Kroki

1. Przeczytaj opis błędu z wiadomości użytkownika albo ze wskazanego przez niego pliku.
   Nie zaglądaj do kodu: zgłoszenie opisuje to, co zobaczył zgłaszający.
2. Przypisz każdy fakt z opisu do jednej z sekcji formatu.
3. W miejsce każdej brakującej informacji wpisz „Nie podano”.
4. Do każdego „Nie podano” i do każdego nieprecyzyjnego określenia dopisz pytanie w sekcji `## Pytania`.

## Format (obowiązkowy)

```
# [obszar] Co nie działa

## Środowisko
- Środowisko: np. produkcja, test
- Wersja aplikacji: ...
- Przeglądarka i system: ...

## Kroki do odtworzenia
1. jedna czynność w punkcie, z wartościami z opisu

## Wynik oczekiwany
Co powinno się stać według zgłaszającego.

## Wynik faktyczny
Co się stało, z treścią komunikatu i wartościami z opisu.

## Pytania
- jedno pytanie na jedną brakującą informację
```

- Obszar to część aplikacji, której dotyczy błąd, np. `[zwroty]`. Jeśli nie wynika z opisu,
  napisz `[nieustalony]`.
- Wszystkie sekcje są zawsze obecne, w tej kolejności. Pustą sekcję wypełnia „Nie podano”.
- Jeśli niczego nie brakuje, w sekcji `## Pytania` napisz samo „Brak”.

## Zasady

- Nie zgaduj. Wynik oczekiwany bierz wyłącznie z opisu, nigdy z kodu ani z własnych założeń.
- Nie podawaj przyczyny błędu. Jeśli zgłaszający sam ją podejrzewa, dopisz ją w wyniku faktycznym
  jako „Przypuszczenie zgłaszającego: ...”.
- Nieprecyzyjne określenia zostaw tak, jak padły („za mały zwrot”), i zapytaj o dokładną wartość.
- Zachowaj informacje o czasie i częstości, np. „wczoraj jeszcze działało”, w wyniku faktycznym.
- Pytaj tylko o to, czego wymagają sekcje formatu. Nie pytaj o coś, co już jest w opisie.
- Nie czekaj na odpowiedzi: od razu oddaj zgłoszenie razem z pytaniami.

## Wynik

Odpowiedz wyłącznie treścią zgłoszenia. Nie zapisuj go do pliku i nigdzie go nie wysyłaj.
