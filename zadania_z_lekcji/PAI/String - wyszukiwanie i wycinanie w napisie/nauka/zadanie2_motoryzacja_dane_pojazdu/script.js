/**
 * Zadanie 2: Ekstrakcja danych diagnostycznych w serwisie pojazdów
 * Użyj metod: indexOf(), slice(), slice(-N)
 */

// Funkcja parsująca wpis serwisowy
function parsujWpisSerwisowy(wpis) {
  // Twoje rozwiazanie: zlokalizuj separatory i wytnij VIN, kod błędu oraz status
  let vinPoczatek = wpis.indexOf('VIN:') + 'VIN:'.length;
  let vinKoniec = wpis.indexOf('#', vinPoczatek);
  let vin = wpis.slice(vinPoczatek, vinKoniec);

  let kodPoczatek = wpis.indexOf('KOD:') + 'KOD:'.length;
  let kodKoniec = wpis.indexOf('#', kodPoczatek);
  let kod = wpis.slice(kodPoczatek, kodKoniec);

  let status = wpis.slice(-5);

  let raport = `=== PROTOKÓŁ STACJI KONTROLI I DIAGNOSTYKI POJAZDÓW ===
  Numer identyfikacyjny VIN: ${vin}
  Zarejestrowany kod usterki: ${kod}
  Priorytet zgłoszenia serwisowego: ${status}`;

  return raport;
}

// Pobranie danych przez prompt poza ciałem funkcji
const domyslnyWpis = "VIN:WAUZZZ8K9BA123456#DATA:2026-05-15#KOD:ERR-AIRBAG-01#STATUS:PILNE";
const wpisUzytkownika = prompt("Wprowadź ciąg danych diagnostycznych pojazdu:", domyslnyWpis);

// Twoje rozwiazanie: wywołaj funkcję dla podanego wpisu i wyświetl raport w #wynik oraz w console.log

let raport1 = parsujWpisSerwisowy(domyslnyWpis);
document.getElementById('wynik').textContent = raport1;
console.log(raport1);