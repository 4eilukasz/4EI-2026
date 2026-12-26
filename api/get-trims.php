<?php
// declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');

require_once __DIR__ . '/pdo-connect.php';

$brand_ID = filter_input(INPUT_GET, 'brand_ID', FILTER_VALIDATE_INT);

if($brand_ID === null || $brand_ID === false || $brand_ID <= 0){
    echo json_encode([]);
    exit();
}

try{

    $stmt = $pdo->prepare(
        "SELECT trim_ID, brand_ID, trim_name
        FROM trims
        -- JOIN brands ON trims.brand_ID = brands.brand_ID 
        WHERE trims.brand_ID = ?
        ORDER BY trim_name ASC");

    $stmt->execute([$brand_ID]);
    $trims = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($trims, JSON_UNESCAPED_UNICODE);
}
catch (PDOException $e){
    http_response_code(500);
    error_log('get-trims.php error: ' . $e->getMessage());
    echo json_encode(['error' => 'Błąd bazy danych przy wyszukaniu wersji wyposażeń'], JSON_UNESCAPED_UNICODE);
}

?>