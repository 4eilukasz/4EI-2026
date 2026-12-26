<?php

session_start();

$loginTrim = trim($_POST['login'] ?? '');
$passwordTrim = trim($_POST['password'] ?? '');

if((!isset($loginTrim)) || (!isset($passwordTrim)) || ($loginTrim === '') || ($passwordTrim === '')){
    $_SESSION['loginError'] = '<span style="color:red">Podaj login i hasło</span>';
    header('Location: index.php');
    exit();
}

require_once __DIR__ . "/api/pdo-connect.php";

try{
    $loginTrim = htmlentities($loginTrim, ENT_QUOTES, "UTF-8");

    $stmt = $pdo->prepare('SELECT * FROM users WHERE username = :username LIMIT 1');
    $stmt->execute([':username' => $loginTrim]);
    $user = $stmt->fetch();

    if($user && password_verify($passwordTrim, $user['password'])){

        session_regenerate_id(true);
        $_SESSION['logged-in'] = true;
        $_SESSION['userID'] = $user['id'];
        $_SESSION['username'] = $user['username'];
        $_SESSION['userEmail'] = $user['email'];
        unset($_SESSION['loginError']);

        header('Location: homepage.php');
        exit();

    } else{
        $_SESSION['loginError'] = '<span style="color:red">Nieprawidłowy login lub hasło</span>';
        header('Location: index.php');
        exit();
    }
} catch(PDOException $e){
    error_log('DB login error: ' . $e->getMessage());
    http_response_code(500);
    echo '<span style="color:red;">Wystąpił problem z logowaniem. Spróbuj zalogować się później</span>';
}

?>