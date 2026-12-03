// Pobierz cel, kwotaMiesieczna
// konto = 0, miesiace = 0
// While (konto < cel) -> dodawaj, wypisuj
let celFinansowy = Number(prompt('jaki jest twoj cel finansowy?'));
let kwotaMiesieczna = Number(prompt('ile oszczedzasz miesiecznie?'));
let stanKonta = 0;
let miesiace = 0;
let raport = '';

while(stanKonta < celFinansowy){
    stanKonta = stanKonta + kwotaMiesieczna;
    miesiace++;
    raport = '<br>miesiac: ' + miesiace + ", stan konta: " + stanKonta;
    document.write(raport);
}
document.write("<br>cel osiagnieto w " + miesiace + " miesiace!");