<?php

session_start();
if((isset($_SESSION['logged-in'])) && ($_SESSION['logged-in'] == true)){     # jezeli uzytkownik jest zalogowany
    header('Location: profile.php');                                     # przekieruj go z panelu logowania na jego profil
    exit();     # zeby nie wykonywal sie caly kod pod spodem
}  

?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zaloguj się</title>
</head>
<body>
    <h1>cozaszrot.pl - polski serwis samochodowy</h1>

    <form action="login.php" method=post>
        
        <label for="login">Login</label>
        <input id="login" name="login" type="text" required><br>

        <label for="password">Hasło</label>
        <input id="password" name="password" type="password" required><br>

        <input type="submit" value="Zaloguj się">

    </form>
    <a href="register.php">Utwóż nowe konto</a>

    <?php

        if(isset($_SESSION['loginError'])){
            echo $_SESSION['loginError'];
        }

        require_once __DIR__ . '/results-html/footer.php';

    ?>

</body>
</html>