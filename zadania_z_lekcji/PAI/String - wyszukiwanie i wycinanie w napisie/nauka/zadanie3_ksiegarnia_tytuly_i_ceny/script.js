/**
 * Zadanie 3: Czyszczenie i normalizacja katalogu w księgarni internetowej
 * Użyj metod: replace(), replaceAll(), includes()
 */

// Funkcja formatująca wpis katalogowy
function formatujWpisKatalogowy(wpisSurowy) {
  // Twoje rozwiazanie: oczyść tytuł ze znaków __, zamień PLN na zł i sprawdź status promocji
  let wpisSpacje = wpisSurowy.replaceAll("__", " ");
  let wpisZL = wpisSpacje.replace('PLN', 'zł');

  let tytulPoczatek = wpisZL.indexOf('TYTUL:') + 'TYTUL:'.length;
  let tytulKoniec = wpisZL.indexOf('#');
  let tytul = wpisZL.slice(tytulPoczatek, tytulKoniec);

  let cenaPoczatek = wpisZL.indexOf('CENA:') + 'CENA:'.length;
  let cenaKoniec = wpisZL.indexOf('zł');
  let cena = wpisZL.slice(cenaPoczatek, cenaKoniec);

  let raport;
  if(wpisZL.includes('PROMOCJA')){
    raport = `=== SYSTEM KATALOGOWY KSIĘGARNI NAUKOWO-TECHNICZNEJ ===
    Znormalizowany tytuł publikacji: ${tytul}
    Cena detaliczna brutto: ${cena}zł
    Status rabatowy: Oferta specjalna w strefie promocji (obniżka naliczona)`;
  } else{
    raport = `=== SYSTEM KATALOGOWY KSIĘGARNI NAUKOWO-TECHNICZNEJ ===
    Znormalizowany tytuł publikacji: ${tytul}
    Cena detaliczna brutto: ${cena}zł
    Status rabatowy: Cena regularna (brak aktywnych zniżek)`;
  }

  return raport;
}

// Dane testowe wczytywane z pliku dane.js (stałe DANE_WPIS_KATALOGOWY_1 i DANE_WPIS_KATALOGOWY_2)
const wpis1 = DANE_WPIS_KATALOGOWY_1;
const wpis2 = DANE_WPIS_KATALOGOWY_2;

let raport1 = formatujWpisKatalogowy(wpis1);
console.log(raport1);

let raport2 = formatujWpisKatalogowy(wpis2);
console.log(raport2);

// Twoje rozwiazanie: wywołaj funkcję dla obu wpisów i wyświetl raport w #wynik oraz w console.log
document.getElementById('wynik').textContent = raport1 + "\n" + raport2;