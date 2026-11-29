/**
 * Zadanie 4: Integrujący system przetwarzania bonów w kawiarni
 * Zintegruj: startsWith(), endsWith(), includes(), indexOf(), slice(), replaceAll()
 */

// Funkcja przetwarzająca bon zamówienia
function przetworzBonZamowienia(bon) {
  // Twoje rozwiazanie: zintegruj walidację, ekstrakcję pól, zamianę separatorów i zwróć raport
  let raport;

  let nrStolikaPoczatek;
  let nrStolikaKoniec;
  let nrStolika;

  let napojRawPoczatek;
  let napojRawKoniec;
  let napojRaw;
  let napoj;

  let uwagiRawPoczatek;
  let uwagiRawKoniec;
  let uwagiRaw;
  let uwagi;

  if(bon.startsWith('STOLIK-')){
    if(bon.endsWith('OPLACONE')){
      nrStolikaPoczatek = bon.indexOf('STOLIK-') + 'STOLIK-'.length;
      nrStolikaKoniec = bon.indexOf('#');
      nrStolika = bon.slice(nrStolikaPoczatek, nrStolikaKoniec);

      napojRawPoczatek = bon.indexOf('NAPOJ:') + 'NAPOJ:'.length;
      napojRawKoniec = bon.indexOf('#', napojRawPoczatek);
      napojRaw = bon.slice(napojRawPoczatek, napojRawKoniec);
      napoj = napojRaw.replaceAll('__', " ");

      uwagiRawPoczatek = bon.indexOf('UWAGI:') + 'UWAGI:'.length;
      uwagiRawKoniec = bon.indexOf('#', uwagiRawPoczatek);
      uwagiRaw = bon.slice(uwagiRawPoczatek, uwagiRawKoniec);
      uwagi = uwagiRaw.replaceAll('__', " ");

      if(bon.includes('RABAT-10')){
        raport = `=== BON KUCHENNY — KAWIARNIA AROMA & BISTRO ===
        Stolik obsługiwany: Stolik nr ${nrStolika}
        Wybrana pozycja: ${napoj}
        Specjalne uwagi klienta: ${uwagi}
        Status rozliczenia: Zamówienie opłacone (rachunek zamknięty)
        Zastosowany rabat: 10% zniżki klubowej naliczone pomyślnie`;
      } else{
        raport = `=== BON KUCHENNY — KAWIARNIA AROMA & BISTRO ===
        Stolik obsługiwany: Stolik nr ${nrStolika}
        Wybrana pozycja: ${napoj}
        Specjalne uwagi klienta: ${uwagi}
        Status rozliczenia: Zamówienie opłacone (rachunek zamknięty)
        Zastosowany rabat: brak`;
      }

    } else{
      raport = `=== BON KUCHENNY — KAWIARNIA AROMA & BISTRO ===
    Zamówienie nieopłacone`;
    }
  } else{
    raport = `=== BON KUCHENNY — KAWIARNIA AROMA & BISTRO ===
    Nieprawidłowy prefix`;
  }

  return raport;
}

// Pobranie danych przez prompt poza ciałem funkcji
const domyslnyBon = DANE_DOMYSLNY_BON;
const wprowadzonyBon = prompt("Wprowadź ciąg zamówienia z terminala kelnerskiego:", domyslnyBon);

// Twoje rozwiazanie: wywołaj funkcję dla podanego bonu i wyświetl raport w #wynik oraz w console.log
let raport1 = przetworzBonZamowienia(domyslnyBon);
console.log(raport1);

document.getElementById('wynik').textContent = raport1;