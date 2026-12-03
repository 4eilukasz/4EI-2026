# Sprawdzian Grupa B – Zadanie 3: Kontrola temperatury

## Cel

Funkcja ocenia odczyt z czujnika. Poniżej 90 stopni system jest w porządku; od 90 wzwyż pojawia się ostrzeżenie o przegrzaniu.

## Przydatne

Próg porównujesz wewnątrz funkcji. Zastanów się, czy 90 ma być jeszcze „OK”, czy już ostrzeżeniem — w zadaniu „mniejsza niż 90” oznacza, że sam 90 to już alarm. W ramce `#status` podajesz dwa odczyty, każdy w nowej linii dzięki `"<br>"`.

## Wymagania

1. W skrypcie zdefiniuj funkcję `sprawdzCzujnik(temperatura)`.
2. Gdy temperatura jest mniejsza niż 90, wypisz „Odczyt [temperatura]: System OK.”.
3. W przeciwnym razie wypisz „Odczyt [temperatura]: Ostrzeżenie: Przegrzanie!”.
4. W ramce `#status` wywołaj funkcję dla 85 stopni i dla 105 stopni.
5. W stopce wpisz swoje imię, nazwisko i klasę.

## Przykład

W ramce `#status` najpierw widać „Odczyt 85: System OK.”, a pod spodem „Odczyt 105: Ostrzeżenie: Przegrzanie!”.
