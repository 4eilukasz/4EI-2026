// Twoje rozwiazanie
let koszyk = parseFloat(prompt("podaj cene koszyka"));
let dostawa;
if(koszyk >= 120){
    dostawa = 0;
} else{
    dostawa = 12;
}
document.write("kwota koszyka: " + koszyk + "<br>dostawa: " + dostawa);