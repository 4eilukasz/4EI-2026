/**
 * Zadanie 1: Weryfikacja formatu identyfikatorów przesyłek kurierskich
 * Użyj metod: startsWith(), endsWith(), includes()
 */

// Funkcja weryfikująca kod paczki
function sprawdzKodPaczki(kod) {
  // Twoje rozwiazanie: sprawdź format kodu i zwróć sformatowany raport za pomocą return
  let raport;
  if(kod.startsWith('PACZKA-') && kod.endsWith('PL')){
    if(kod.includes('-EXP-')){
      raport = `=== RAPORT SYSTEMU LOGISTYCZNEGO KURIER-EXPRESS ===
      Format kodu jest w 100% poprawny dla przesyłek krajowych.
      Opcja ekspresowa: TAK (przesyłka priorytetowa).
      Kod: ${kod}`;
    } else{
      raport = `=== RAPORT SYSTEMU LOGISTYCZNEGO KURIER-EXPRESS ===
      Format kodu jest w 100% poprawny dla przesyłek krajowych.
      Opcja ekspresowa: NIE (przesyłka standardowa).
      Kod: ${kod}`;
    }
  } else {
    raport = `=== RAPORT SYSTEMU LOGISTYCZNEGO KURIER-EXPRESS ===
    BŁĄD: Kod nie spełnia standardu przesyłki krajowej PACZKA-...-PL.
    Kod: ${kod}`;
  }

  return raport;
}

// Dane testowe
const kodTestowy1 = "PACZKA-EXP-84920-PL";
const kodTestowy2 = "KURIER-STD-31049-DE";

// Twoje rozwiazanie: wywołaj funkcję dla obu kodów i wyświetl raport w #wynik oraz w console.log

let raport1 = sprawdzKodPaczki(kodTestowy1);
console.log(raport1);
let raport2 = sprawdzKodPaczki(kodTestowy2);
console.log(raport2);

document.getElementById('wynik').textContent = raport1 + "\n" + raport2;