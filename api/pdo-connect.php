<?php

$dsn = 'mysql:host=localhost;dbname=cozaszrotpl;charset=utf8mb4';
$dbUser = 'szrot';
$dbPass = 'szrot';
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION, // odpowiednik MYSQLI_REPORT_STRICT
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $dbUser, $dbPass, $options);
    // $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    error_log('Database connection error: ' . $e->getMessage());
    http_response_code(500);
    exit('There was a problem establishing a connection with the database. Try again later.');
}

?>