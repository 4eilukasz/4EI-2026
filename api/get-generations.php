<?php
header('Content-Type: application/json; charset=utf-8');

require_once __DIR__ . '/pdo-connect.php';

// Sprawdzamy model_ID, bo to ono przychodzi z JavaScriptu
if(isset($_GET['model_ID']) && !empty($_GET['model_ID'])){

    $model_ID = intval($_GET['model_ID']);

    try{
        // Pobieramy generacje dla konkretnego model_ID
        $stmt = $pdo->prepare("SELECT generation_ID, generation_name FROM generations WHERE model_ID = ? ORDER BY generation_name ASC");
        $stmt->execute([$model_ID]);
        $generations = $stmt->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode($generations);
    }
    catch (PDOException $e){
        echo json_encode(['error' => 'Błąd bazy danych przy wyszukaniu generacji']);
    }
}
else {
    echo json_encode([]);
}
?>