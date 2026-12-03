// Twoje rozwiazanie
let data = prompt("podaj date w formacie RRRR-MM-DD");
let rok = data.slice(0, 4);
let miesiac = data.slice(5, 7);
let raport = 'Rok: ' + rok + ", miesiac: " + miesiac;

document.getElementById('wynik').textContent = raport;