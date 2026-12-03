// Twoje rozwiązanie
let numerKonta = prompt('podaj numer konta');
let numerKontaBezSpacji = numerKonta.replaceAll(" ", "");
let numerKontaPogrupowanyPoCzteryCyfry = '';
for(let i=0; i<=numerKontaBezSpacji.length; i=i+4){
    numerKontaPogrupowanyPoCzteryCyfry += numerKontaBezSpacji.slice(i, i+4) + " ";
}
document.getElementById('wynik').textContent = numerKontaPogrupowanyPoCzteryCyfry;