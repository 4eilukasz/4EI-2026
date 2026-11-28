// Twoje rozwiazanie
let temp = Number(prompt("podaj temperature"));
if(temp < 0){
    document.write(temp + "*C, mroz");
} else if(temp >= 0 && temp <=15){
    document.write(temp + "*C, chlodno");
} else if(temp > 15 && temp <= 25){
    document.write(temp + "*C, cieplo");
} else{
    document.write(temp + "*C, goraco");
}