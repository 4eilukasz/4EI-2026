<?php

session_start();

if($_SERVER['REQUEST_METHOD'] === 'POST'){
    
    $allRight = true;

    $loginTrim = trim($_POST['login'] ?? '');
    $emailTrim = trim($_POST['email'] ?? '');
    $password1Trim = trim($_POST['password1'] ?? '');
    $password2Trim = trim($_POST['password2'] ?? '');
    $toc = isset($_POST['toc']);


    if(isset($loginTrim) && isset($emailTrim) && isset($password1Trim) && isset($password2Trim)){

        # login
        if(strlen($loginTrim) < 3 || (strlen($loginTrim) > 20)){
            $allRight = false;
            $_SESSION['formLoginError'] = 'Login musi posiadać od 3 do 20 znaków.';
        }

        if(ctype_alnum($loginTrim) == false){
            $allRight = false;
            $_SESSION['formLoginError'] = 'Login może składać się tylko ze znaków i cyfr (bez polskich znaków).';
        }
        
        # e-mail
        $emailSanitized = filter_var($emailTrim, FILTER_SANITIZE_EMAIL);
        if(((filter_var($emailSanitized, FILTER_VALIDATE_EMAIL)) == false) || ($emailTrim != $emailSanitized)){
            $allRight = false;
            $_SESSION['formEmailError'] = 'Podaj poprawny adres e-mail.';
        }

        # passwords
        if((strlen($password1Trim) < 8) || (strlen($password1Trim) > 20) || (strlen($password2Trim) < 8) || (strlen($password2Trim) > 20)){
            $allRight = false;
            $_SESSION['formPasswordsError'] = 'Hasło musi posiadać od 8 do 20 znaków.';
        }
        if($password1Trim != $password2Trim){
            $allRight = false;
            $_SESSION['formPasswordsError'] = 'Wpisane hasła nie są takie same.';
        }

        # toc
        $_SESSION['formTOC'] = $toc;
        if($toc == false){
            $allRight = false;
            $_SESSION['formTOCError'] = 'Zaakceptuj regulamin.';
        }

        $_SESSION['formLogin'] = $loginTrim;
        $_SESSION['formEmail'] = $emailTrim;

    }

    if($allRight === true){

        require_once __DIR__ . "/api/pdo-connect.php";

        try{
            $stmt = $pdo->prepare('SELECT id FROM users WHERE email = :email LIMIT 1');
            $stmt->execute([':email' => $emailTrim]);
            $user = $stmt->fetch();
            if($user !== false){
                $allRight = false;
                $_SESSION['formEmailError'] = 'Konto z takim adresem e-mail już istnieje';
            }

            $stmt = $pdo->prepare('SELECT id FROM users WHERE username = :username LIMIT 1');
            $stmt->execute([':username' => $loginTrim]);
            $user = $stmt->fetch();
            if($user !== false){
                $allRight = false;
                $_SESSION['formLoginError'] = 'Konto z takim loginem już istnieje';
            }

            if($allRight === true){
                $passwordHash = password_hash($password1Trim, PASSWORD_DEFAULT);
                $query = 'INSERT INTO users(`username`, `password`, `email`) VALUES (:username, :password, :email)';
                $stmt = $pdo->prepare($query);
                $stmt->execute([
                    ':username' => $loginTrim,
                    ':password' => $passwordHash,
                    ':email' => $emailTrim,
                ]);

                unset($_SESSION['formLogin'], $_SESSION['formEmail'], $_SESSION['formTOC']);
                $_SESSION['loginSuccessful'] = true;
                header('Location: welcome.php');
                exit;
            }
        } catch (PDOException $e) {
            error_log('Błąd rejestracji (PDO): ' . $e->getMessage());
            http_response_code(500);
            echo '<span style="color:red;">Błąd serwera, spróbuj zarejestrować się później</span>';
        }
    }
}

?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zarejestruj się</title>

    <style>
        .error
        {
            color:red;
            margin-top: 10px;
            margin-bottom: 10px;
        }
    </style>

</head>
<body>
    <h1>cozaszrot.pl - Zarejestruj się</h1>

    <form action="#" method="post">
        
        <label for="login">Login</label>
        <input type="text" name="login" id="login" value="<?php
            if(isset($_SESSION['formLogin'])){
                echo $_SESSION['formLogin'];
                unset($_SESSION['formLogin']);
            }
        ?>"><br>
        <?php
            if(isset($_SESSION['formLoginError'])){
                echo '<div class="error">' . $_SESSION['formLoginError'] . '</div>';
                unset($_SESSION['formLoginError']);
            }
        ?>

        <label for="email">E-mail</label>
        <input type="email" name="email" id="email" value="<?php
            if(isset($_SESSION['formEmail'])){
                echo $_SESSION['formEmail'];
                unset($_SESSION['formEmail']);
            }
        ?>"><br>
        <?php
            if(isset($_SESSION['formEmailError'])){
                echo '<div class="error">' . $_SESSION['formEmailError'] . '</div>';
                unset($_SESSION['formEmailError']);
            }
        ?>

        <label for="password1">Hasło</label>
        <input type="password" name="password1" id="password1"><br>
        <?php
            if(isset($_SESSION['formPasswordsError'])){
                echo '<div class="error">' . $_SESSION['formPasswordsError'] . '</div>';
                unset($_SESSION['formPasswordsError']);
            }
        ?>

        <label for="password2">Powtórz hasło</label>
        <input type="password" name="password2" id="password2"><br>

        <label for="toc">Akceptuję <a href="regulamin.pdf">regulamin</a></label>
        <input type="checkbox" name="toc" id="toc"
        <?php
            if(isset($_SESSION['formTOC'])){
                echo "checked";
                unset($_SESSION['formTOC']);
            }
        ?>><br>
        <?php
            if(isset($_SESSION['formTOCError'])){
                echo '<div class="error">' . $_SESSION['formTOCError'] . '</div>';
                unset($_SESSION['formTOCError']);
            }
        ?>
        
        <input type="submit" value="Zarejestruj się">
    </form>

    <?php
        require_once __DIR__ . '/results-html/footer.php';
    ?>
    
</body>
</html>