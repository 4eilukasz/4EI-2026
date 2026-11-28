// Twoje rozwiazanie
let kwota = parseFloat(prompt('podaj kwote'));
let rabat = 0;
let komunikat;
if(kwota >= 0 && kwota < 50){
    rabat = 0;
    komunikat = `kwota: ${kwota}
    rabat: ${rabat*100}%`;
} else if(kwota >= 50 && kwota < 100){
    rabat = 0.05;
    komunikat = `kwota: ${kwota}
    rabat: ${rabat*100}%`;
} else if(kwota >= 100){
    rabat = 0.10;
    komunikat = `kwota: ${kwota}
    rabat: ${rabat*100}%`;
} else{
    komunikat = `blad`;
}

document.write(komunikat);