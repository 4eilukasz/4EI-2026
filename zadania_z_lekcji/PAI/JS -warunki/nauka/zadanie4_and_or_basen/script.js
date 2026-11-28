// Twoje rozwiazanie
let wiek = Number(prompt("podaj wiek"));
let umiejetnoscPlywania = prompt("czy umiesz plywac (tak/nie)");
let umiejetnoscPlywaniaMale = umiejetnoscPlywania.toLowerCase();
let opiekun = prompt("czy jestes z opiekunem (tak/nie)");
let opiekunMale = opiekun.toLowerCase(); 

if(umiejetnoscPlywaniaMale == 'tak' && (wiek >= 12 || opiekunMale == 'tak')){
    document.write("wstep dozwolony");
} else{
    document.write("brak wstepu");
}