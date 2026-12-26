<?php
session_start();

if (!isset($_SESSION['logged-in'])) {
    header('Location: index.php');
    exit();
}

require_once __DIR__ . '/api/pdo-connect.php';
require_once __DIR__ . '/api/car-query.php';
require_once __DIR__ . '/api/variable-functions.php';

$cars = [];
$dbError = null;

try {
    $cars = searchCars($pdo, $_GET);
} catch (PDOException $e) {
    error_log('results.php error: ' . $e->getMessage());
    $dbError = 'Nie udało się pobrać wyników z bazy danych.';
}

$queryBack = http_build_query(array_filter(
    $_GET,
    static fn($v) => is_scalar($v) && trim((string) $v) !== ''
));
?>
<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <title>Wyniki wyszukiwania</title>
</head>
<body>
    <nav>
        <a href="homepage.php">Zmień filtry</a>
        <a href="profile.php">Profil</a>
        <a href="regulamin.php">Regulamin</a>
    </nav><hr>

    <h1>Wyniki wyszukiwania</h1>

    <?php if ($dbError !== null): ?>
        <p class="error"><?= htmlspecialchars($dbError, ENT_QUOTES, 'UTF-8') ?></p>
    <?php else: ?>
        <p class="config-count">Znaleziono konfiguracji: <?= count($cars) ?></p>

        <?php if ($cars === []): ?>
            <p class="empty-state">Brak konfiguracji spełniających wybrane kryteria.</p>
        <?php else: ?>
            <div class="results-grid">
                <?php foreach ($cars as $car): ?>
                    <?php

                        require __DIR__ . '/api/car-production-years.php';

                        require __DIR__ . '/api/car-prices.php';

                        // require __DIR__ . '/api/engine-specs.php';

                        // require __DIR__ . '/api/gearbox-specs.php';

                        // require __DIR__ . '/api/other-specs.php';

                        require __DIR__ . '/api/variable-names.php';

                    ?>
                    <article class="car">
                        
                        <?php

                            require __DIR__ . '/results-html/car-card.php';
                            require __DIR__ . '/results-html/car-article.php';
                            require __DIR__ . '/results-html/engine-specs.php';
                            require __DIR__ . '/results-html/gearbox-specs.php';
                            require __DIR__ . '/results-html/car-price.php';
                            require __DIR__ . '/results-html/other-specs.php';
                            require __DIR__ . '/results-html/car-facts.php';
                        ?>
                    
                    </article>
                    <hr>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>

    <?php
        require_once __DIR__ . '/results-html/footer.php';
    ?>

</body>
</html>