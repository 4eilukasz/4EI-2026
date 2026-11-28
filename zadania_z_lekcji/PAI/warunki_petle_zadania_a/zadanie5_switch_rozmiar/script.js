// Twoje rozwiazanie
let rozmiar = prompt('podaj rozmiar');
// let rozmiarDuze = rozmiar.toUpperCase();
let komunikat;

switch(rozmiar){
    case 'S':
        komunikat = 'S - małe';
        break;
    case 'M':
        komunikat = 'M - średni';
        break;
    case 'L':
        komunikat = 'L - duży';
        break;
    case 'XL':
        komunikat = 'XL - bardzo duży';
        break;
    default:
        komunikat = 'nieznany rozmiar';
        break;
}

document.write(komunikat);