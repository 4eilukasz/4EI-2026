// Twoje rozwiazanie
let sztuki = Number(prompt('podaj liczbe sztuk'));
let komunikat;
if(sztuki > 0){
    komunikat = 'towar dostepny';
    document.write('liczba sztuk: ' + sztuki + "<br>" + komunikat);
} else if(sztuki === 0){
    komunikat = 'towar niedostepny';
    document.write('liczba sztuk: ' + sztuki + "<br>" + komunikat);
} else{
    document.write('blad');
}