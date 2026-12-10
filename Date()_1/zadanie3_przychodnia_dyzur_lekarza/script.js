// Zadanie 3: Przychodnia lekarska — weryfikacja dyżuru i nazwy dnia tygodnia

// KROK 1: Przygotuj tablicę nazw dni tygodnia (indeks 0 = Niedziela)
const dniTygodnia = [
  "Niedziela",
  "Poniedziałek",
  "Wtorek",
  "Środa",
  "Czwartek",
  "Piątek",
  "Sobota"
];

// KROK 2: Zaimplementuj funkcję sprawdzDyzurPoradni()
function sprawdzDyzurPoradni() {
  // TODO: Utwórz nową instancję Date
  const dzisiaj = new Date();
  // TODO: Pobierz dzień tygodnia za pomocą metody getDay()
  const dzienNumer = dzisiaj.getDay();
  // TODO: Pobierz polską nazwę dnia z tablicy dniTygodnia
  const dzienNazwa = dniTygodnia[dzienNumer];
  // TODO: Sprawdź, czy dzień to weekend (0 lub 6) i dobierz odpowiedni status trybu pracy
  let tryb = '';
  if(dzienNumer === 0 || dzienNumer === 6){
    tryb = 'Dyżur świąteczno-weekendowy (SOR)';
  } else{
    tryb = 'Standardowe przyjęcia pacjentów w poradni';
  }
  // TODO: Zbuduj i zwróć raport tekstowy
  const raport = `=== CENTRUM MEDYCZNE ZDROWIE - HARMONOGRAM PRZYJĘĆ ===
  Dzień tygodnia: ${dzienNazwa}
  Tryb pracy gabinetu: ${tryb}`;

  return raport;
}

// KROK 3: Wywołaj funkcję i wypisz wynik do #wynik
const raportDyzuru = sprawdzDyzurPoradni();
document.getElementById("wynik").textContent = raportDyzuru;
console.log(sprawdzDyzurPoradni());