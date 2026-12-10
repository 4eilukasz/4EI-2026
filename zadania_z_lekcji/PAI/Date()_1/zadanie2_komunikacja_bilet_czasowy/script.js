// Zadanie 2: Komunikacja miejska — formatowanie czasu skasowania biletu

// KROK 1: Pobierz numer linii za pomocą prompt() z wartością domyślną "14"
const numerLinii = prompt("Podaj numer linii tramwajowej:", "14");

// KROK 2: Zaimplementuj funkcję skasujBilet(linia)
function skasujBilet(linia) {
  // TODO: Utwórz nową instancję obiektu Date
  const dzisiaj = new Date();
  // TODO: Odczytaj godziny (getHours()), minuty (getMinutes()) i sekundy (getSeconds())
  const godziny = dzisiaj.getHours();
  const minuty = dzisiaj.getMinutes();
  const sekundy = dzisiaj.getSeconds()
  // TODO: Sformatuj każdą wartość do dwóch cyfr za pomocą String(...).padStart(2, "0")
  const godzinyPad = String(godziny).padStart(2, "0");
  const minutyPad = String(minuty).padStart(2, "0");
  const sekundyPad = String(sekundy).padStart(2, "0");
  // TODO: Złóż czas w formacie GG:MM:SS i zwróć pełną treść biletu
  const ggmmss = godzinyPad+":"+minutyPad+":"+sekundyPad;

  const raport = `=== ELEKTRONICZNY BILET CZASOWY - METRO-BUS ===
  Linia komunikacyjna nr: ${numerLinii}
  Godzina skasowania biletu: ${ggmmss}
  Ważność biletu: 45 minut od momentu skasowania`;
  return raport;
}

// KROK 3: Wywołaj funkcję dla pobranej linii i wyświetl bilet w #wynik
const biletTekst = skasujBilet(numerLinii);
document.getElementById("wynik").textContent = biletTekst;
