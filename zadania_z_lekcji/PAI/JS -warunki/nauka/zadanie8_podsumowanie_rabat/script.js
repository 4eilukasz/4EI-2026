// Twoje rozwiazanie
let koszyk = parseFloat(prompt('podaj cene koszyka'));
let karta = prompt('czy masz karte (tak/nie)?');
let kartaMale = karta.toLowerCase();
let kodReal = 'START';
let kodKlient = prompt('podaj kod promocyjny');
let kodKlientDuze = kodKlient.toUpperCase();
let rabat = 0;
let zaplata;
let komunikat;

if(koszyk < 0){
    document.write('bledna kwota');
} else if(koszyk >= 200 && karta === 'tak'){
    rabat = 0.15;
    zaplata = koszyk - (koszyk * rabat);
    komunikat = `koszyk: ${koszyk}
    rabat: ${rabat*100}%
    kwota do zaplaty: ${zaplata}`;
    document.write(komunikat);
} else if(koszyk >= 200 && karta === 'nie'){
    rabat = 0.10;
    zaplata = koszyk - (koszyk * rabat);
    komunikat = `koszyk: ${koszyk}
    rabat: ${rabat*100}%
    kwota do zaplaty: ${zaplata}`;
    document.write(komunikat);
} else if(koszyk >= 100 || kodKlientDuze === 'START'){
    rabat = 0.05;
    zaplata = koszyk - (koszyk * rabat);
    komunikat = `koszyk: ${koszyk}
    rabat: ${rabat*100}%
    kwota do zaplaty: ${zaplata}`;
    document.write(komunikat);
} else {
    rabat = 0;
    zaplata = koszyk - (koszyk * rabat);
    komunikat = `koszyk: ${koszyk}
    rabat: ${rabat*100}%
    kwota do zaplaty: ${zaplata}`;
    document.write(komunikat);
}

