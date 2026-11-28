// Zadanie: Wypisz liczby z przedziału <A, B>
// Pamiętaj o konwersji typów! (parseInt)
let A = Number(prompt("podaj poczatek przedzialu"));
let B = Number(prompt("podaj koniec przedzialu"));
let i;

if(B<A){
    for(i=B; i<=A; i++){
        document.write(i + ", ");
    }
} else{
    for(i=A; i<=B; i++){
    document.write(i + ", ");
    }
}