<?php
    session_start();

    if(!isset($_SESSION['logged-in']))         # jezeli uzytkownik nie jest zalogowany
        {
            header('Location: index.php');      # przenies go na ekran logowania i zakoncz wykonywanie kodu pod spodem
            exit();
        }
?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profil użytkownika</title>
</head>
<body>
    <nav>
        <a href="profile.php">Profil</a>
        <a href="regulamin.pdf">Regulamin</a>
        <a href="homepage.php">Strona główna</a>
        <a href="logout.php">Wyloguj się</a>
    </nav>

    <hr>
    
    <h1>Profil użytkownika</h1>

    <?php
        echo "<p>Witaj " . $_SESSION['username']."! Jaki szrot masz dziś na myśli?</p>";
        echo "<p>Twój adres e-mail to: " . $_SESSION['userEmail'] . "</p>";
    
        require_once __DIR__ . '/results-html/footer.php';
    ?>
</body>
</html>