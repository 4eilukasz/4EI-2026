// Zadanie 4: Hotelarstwo — integracyjna karta meldunkowa gościa

// KROK 1: Słownik nazw dni tygodnia (indeks 0 = Niedziela)
const dniTygodnia = [
  "Niedziela",
  "Poniedziałek",
  "Wtorek",
  "Środa",
  "Czwartek",
  "Piątek",
  "Sobota"
];

// KROK 2: Zaimplementuj funkcję generujKarteMeldunkowa(nazwiskoGoscia, numerPokoju)
function generujKarteMeldunkowa(nazwiskoGoscia, numerPokoju) {
  // TODO: Utwórz nową instancję obiektu Date
  const dzisiaj = new Date();
  // TODO: Pobierz rok, miesiąc (+1) oraz dzień z dopełnieniem padStart(2, "0")
  const rok = dzisiaj.getFullYear();
  const miesiac = String(dzisiaj.getMonth()+1).padStart(2, "0");
  const dzien = String(dzisiaj.getDate()).padStart(2, "0");
  const dzienNumer = dzisiaj.getDay();
  // TODO: Pobierz godzinę i minutę z dopełnieniem padStart(2, "0")
  const godzina = String(dzisiaj.getHours()).padStart(2, "0");
  const minuta = String(dzisiaj.getMinutes()).padStart(2, "0");
  // TODO: Pobierz polską nazwę dnia tygodnia z tablicy dniTygodnia
  const dzienNazwa = dniTygodnia[dzienNumer];
  // TODO: Skomponuj wielowierszowy raport z danymi gościa i zwróć go
  const data = rok+"-"+miesiac+"-"+dzien+" "+godzina+":"+minuta;

  const raport = `=== HOTEL REZYDENCJA PARKOWA - KARTA REJESTRACYJNA GOŚCIA ===
  Gość: ${nazwiskoGoscia} | Pokój nr: ${numerPokoju}
  Data i godzina zameldowania: ${data}
  Dzień zameldowania: ${dzienNazwa}
  Status rezerwacji: Potwierdzona w systemie centralnym`

  return raport;
}

// KROK 3: Wywołaj funkcję dla parametrów "Nowak", 104 i wyświetl wynik w #wynik
const kartaGoscia = generujKarteMeldunkowa("Nowak", 104);
document.getElementById("wynik").textContent = kartaGoscia;