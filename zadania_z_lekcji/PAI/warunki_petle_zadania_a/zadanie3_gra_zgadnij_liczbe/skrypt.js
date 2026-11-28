// Ustal szukaną liczbę
// Pętla do...while z promptami i alertami
// Gratulacje po pętli

let liczba = 7;
let traf;
let proba = 0;

do{
    traf = Number(prompt(('zgadnij liczbe z przedzialu od 1 do 100')));
    if(traf > liczba){
        alert('za duzo');
    } else if(traf < liczba){
        alert('za malo');
    }
    proba++;
} while(traf != liczba);

document.write('<br>brawo, zgadles!<br>proba: ' + proba);