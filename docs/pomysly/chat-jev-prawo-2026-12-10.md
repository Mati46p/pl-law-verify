# Chat Jev „prawo” z przypisami do dowodów – brief (2026-12-10)

## Wizja
Na z-dykty.pl/prawo prawnik albo obywatel pyta o polską ustawę i dostaje odpowiedź, w której każde zdanie ma
przypis do dowodu: cytat z linkiem ISAP, plik Lean i (dla sprzeczności) kontrprzykład Z3. Bez dowodu – odmowa.

## Podział ról (decyzja właściciela)
- **pl-law-verify** = repo badawcze (wzór: lexifina/lean-us-law). Liczy usterki i sprzeczności, publikuje
  statyczny kontrakt danych (`docs/kontrakt-prawo.md`, `schema/prawo/`, eksport `tools/export_prawo.py`).
- **Z_dykty** = aplikacja. Chat, widoki i funkcje powstają na podstronie `/prawo`, na danych z kontraktu.
- `tools/baza` (API/MCP, #30) zostaje narzędziem badawczym do lokalnej pracy, nie backendem aplikacji.

## Decyzje
- Odbiorcy: prawnicy, legislatorzy, obywatele. Jedna odpowiedź + rozwijane szczegóły (Lean, Z3) – default seniora.
- Pytania: usterki i sprzeczności z analizy oraz treść przepisów.
- Bez dowodu: odmowa „brak dowodu w bazie”.
- Przypis: cytat + ISAP, plik Lean, model Z3.
- Silnik: wzorzec z Z_dykty – Jev (TypeSafe, `jev-latest`) klasyfikuje pytanie do zamkniętej listy
  (typ pytania, akt, przepis), odpowiedź składa szablon z danych kontraktu; zapas bez LLM. Default seniora.
- Historia rozmów: brak na MVP.
- Stopka: „to nie porada prawna; stan danych z dnia X” (z `indeks.json.wygenerowano`). Default seniora.

## Zakres
- **Tu (pl-law-verify):** rozszerzyć kontrakt (bez zmiany `wersja`, pola opcjonalne):
  `sprzecznosci.json` (z `norm_candidates.json`: przepisy, cytaty, klasa, model Z3), w wnioskach `plik_lean`
  (URL GitHub do pliku w `PlLaw/Acts`), słownik nazw i skrótów aktów do rozpoznawania (`akty_nazwy.json`).
- **Z_dykty (issue `pomysl` w tamtym repo):** silnik czatu `/prawo` na kontrakcie, UI z przypisami.
- Później: treść przepisów w kontrakcie (pełne teksty), RSS sprzeczności, „Sprawdź swój przypadek”.

## Ryzyka
- Chat odpowiada tylko na przewidziane typy pytań (cena zerowych zmyśleń).
- Sprzeczności liczone dziś tylko dla fragmentu KC (art. 535–602); zakres chatu tak wąski jak analiza.

## Następny krok
Worktree `kontrakt-dowody` w pl-law-verify: rozszerzenie kontraktu; równolegle issue w Mati46p/Z_dykty.
