// Zadanie 1: Wypożyczalnia Auto-Drive — pobieranie bieżącej daty umowy

// KROK 1: Pobierz nazwisko najemcy za pomocą prompt() z wartością domyślną "Kowalski"
const nazwiskoNajemcy = prompt("Podaj nazwisko najemcy:", "Kowalski");

// KROK 2: Zaimplementuj funkcję generujDaneUmowy(nazwisko)
function generujDaneUmowy(nazwisko) {
  // TODO: Utwórz nową instancję obiektu Date za pomocą new Date()
  const dzisiaj = new Date();
  // TODO: Odczytaj pełny rok za pomocą metody getFullYear()
  const rok = dzisiaj.getFullYear();
  // TODO: Odczytaj miesiąc metodą getMonth() i dodaj 1
  const miesiac = dzisiaj.getMonth() + 1;
  // TODO: Odczytaj dzień miesiąca metodą getDate()
  const dzien = dzisiaj.getDate();
  // TODO: Zbuduj i zwróć wielowierszowy łańcuch znaków z nagłówkiem i danymi umowy
  const data = rok+"-"+miesiac+"-"+dzien;

  const raport = `=== UMOWA WYPOŻYCZENIA POJAZDU - AUTO-DRIVE ===
  Data sporządzenia dokumentu: ${data}
  Najemca pojazdu: Pan/Pani ${nazwiskoNajemcy}
  Status weryfikacji: Zgłoszenie przyjęte do realizacji`;
  
  return raport;
}

// KROK 3: Wywołaj funkcję dla pobranego nazwiska i wypisz rezultat do #wynik za pomocą textContent
const wynikUmowy = generujDaneUmowy(nazwiskoNajemcy);
document.getElementById("wynik").textContent = wynikUmowy;