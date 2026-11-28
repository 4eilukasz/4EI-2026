// Twoje rozwiazanie
let ocena = Number(prompt('wpisz ocene'));
let wiadomosc;

switch(ocena){
    case 6:
    case 5:
        wiadomosc = 'wyroznienie';
        break;
    case 4:
    case 3:
        wiadomosc = 'ocena pozytywna';
        break;
    case 2:
    case 1:
        wiadomosc = 'do poprawy';
        break;
    default:
        wiadomosc = 'nieznana ocena';
        break;
}

document.write("ocena: " + ocena + ", " + wiadomosc);