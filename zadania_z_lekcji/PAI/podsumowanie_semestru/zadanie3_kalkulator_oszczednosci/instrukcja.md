# Sprawdzian Grupa 2 – Zadanie 3: Kalkulator oszczędności

## Cel

Policz, ile miesięcy zajmie uzbieranie podanego celu przy stałej miesięcznej wpłacie. W każdym miesiącu pokaż stan konta, a na końcu — ile miesięcy to trwało.

## Przydatne

Nie wiesz z góry, ile będzie obrotów, więc lepiej pasuje `while` niż `for` z twardym limitem. W każdym obrocie dokładasz wpłatę do stanu i zwiększasz licznik miesięcy. Pętla trwa, dopóki stan jest mniejszy od celu. Wynik miesiąca wypisuj wewnątrz pętli, a podsumowanie — po niej.

## Wymagania

1. Pobierz cel finansowy oraz miesięczną kwotę oszczędzania.
2. Użyj pętli `while`.
3. W każdym obiegu dodaj oszczędności do stanu konta i zwiększ licznik miesięcy.
4. Pętla działa, dopóki stan konta jest mniejszy od celu.
5. Wypisz stan po każdym miesiącu oraz zdanie, po ilu miesiącach osiągnięto cel.

## Przykład

Wpisz cel `300` i wpłatę `100`. Na stronie widać: miesiąc 1 — 100 zł, miesiąc 2 — 200 zł, miesiąc 3 — 300 zł, a potem „Cel osiągnięto w 3 miesiące!”.
