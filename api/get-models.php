<?php
header('Content-Type: application/json; charset=utf-8');

require_once __DIR__ . '/pdo-connect.php';

if(isset($_GET['brand_ID']) && !empty($_GET['brand_ID'])){

    $brand_ID = intval($_GET['brand_ID']);

    try{
        $stmt = $pdo->prepare("SELECT model_ID, model_name FROM models WHERE brand_ID = ? ORDER BY model_name ASC");
        $stmt->execute([$brand_ID]);
        $models = $stmt->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode($models);
    } catch (PDOException $e){
        error_log('There was an unexpected error fetching the models: ' . $e->getMessage());
        http_response_code(500);
        echo json_encode(['error' => 'Błąd bazy danych przy wyszukaniu modeli']);
    }
} else {
    echo json_encode([]);
}

?>