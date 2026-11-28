// Twoje rozwiazanie
let loginReal = 'uczen';
let hasloReal = '1234';

let login = prompt("wpisz login");
let haslo = prompt("wpisz haslo");
let regulamin = prompt("akceptujesz regulamin? (tak/nie)");
let loginMale = login.toLowerCase();
let hasloMale = haslo.toLowerCase();
let regulaminMale = regulamin.toLowerCase();

if(loginMale === loginReal && hasloMale === hasloReal && regulaminMale === 'tak'){
    document.write('zalogowano');
} else{
    document.write('odmowa dostepu');
}