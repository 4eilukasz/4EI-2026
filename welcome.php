<?php
        
session_start();

if(!isset($_SESSION['loginSuccessful'])){     # jezeli uzytkownikowi nie udalo sie zarejestrowac
        header('Location: index.php');
        exit();     # zeby nie wykonywal sie caly kod pod spodem
} else{
    unset($_SESSION['loginSuccessful']);
}

# usuniecie zapamietanych zmiennych ustawionych w razie nieudanej rejestracji
if(isset($_SESSION['formLogin'])) unset($_SESSION['formLogin']);
if(isset($_SESSION['formEmail'])) unset($_SESSION['formEmail']);
if(isset($_SESSION['formPassword1'])) unset($_SESSION['formPassword1']);
if(isset($_SESSION['formPassword2'])) unset($_SESSION['formPassword2']);
if(isset($_SESSION['formTOC'])) unset($_SESSION['formTOC']);

# usuniecie errorow rejestracyjncyh
if(isset($_SESSION['formLoginError'])) unset($_SESSION['formLoginError']);
if(isset($_SESSION['formEmailError'])) unset($_SESSION['formEmailError']);
if(isset($_SESSION['formPasswordsError'])) unset($_SESSION['formPasswordsError']);
if(isset($_SESSION['formTOCError'])) unset($_SESSION['formTOCError']);

?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Witamy</title>
</head>
<body>
    
    <h1>Witamy w serwisie</h1>

    <a href="login.php">Zaloguj się</a>

</body>
</html>