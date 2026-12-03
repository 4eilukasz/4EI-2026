// Twoje rozwiazanie
let x1 = Number(prompt('podaj wspolrzedna x1'));
let y1 = Number(prompt('podaj wspolrzedna y1'));
let x2 = Number(prompt('podaj wspolrzedna x2'));
let y2 = Number(prompt('podaj wspolrzedna y2'));

let odleglosc = Math.sqrt(Math.pow((x2 - x1), 2) + Math.pow((y2 - y1), 2));
document.getElementById('wynik').textContent = "Odleglosc: " + odleglosc;