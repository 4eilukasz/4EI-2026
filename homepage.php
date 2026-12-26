<?php
        
session_start();

if(!isset($_SESSION['logged-in'])){
    header('Location: index.php');
    exit();
}

require_once __DIR__ . '/api/pdo-connect.php';
require_once __DIR__ . '/api/variable-functions.php';

?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <script src="./js/show-models.js" defer></script>
    <script src="./js/show-generations.js" defer></script>
    <script src="./js/sync-years-power-capacity-torque.js" defer></script>
    <script src="./js/show-trims.js" defer></script>
    <!-- <script src="./js/production-years-sync.js" defer></script>
    <script src="./js/power.js" defer></script>
    <script src="./js/capacity.js" defer></script>
    <script src="./js/torque.js" defer></script> -->

    <link rel="stylesheet" href="style.css">
    <title>Strona główna</title>
</head>
<body>
    <nav>
        <a href="profile.php">Profil</a>
        <a href="regulamin.php">Regulamin</a>
    </nav><hr>

    <h1>Strona główna</h1>

    <div class="wyszukaj">
        <h2>Wyszukaj samochód</h2>

        <form id="search-form" method="get" action="results.php">
            <!-- brand -->
            <?php
                $stmt = $pdo->query('SELECT brand_ID, brand_name FROM brands ORDER BY brand_name ASC');
                $brands = $stmt->fetchAll();
            ?>
            <select name="brand" id="brand">
                <option value="" disabled selected hidden>Marka</option>
                <?php foreach ($brands as $brand):?>
                    <option value="<?= (int) $brand['brand_ID'] ?>">
                        <?= mb_convert_case((htmlspecialchars($brand['brand_name'], ENT_QUOTES, 'UTF-8')), MB_CASE_TITLE, 'UTF-8') ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <!-- model -->
            <select name="model" id="model">
                <option value="" disabled selected hidden>Model</option>
                <option value="" disabled>Wybierz markę</option>
            </select>

            <!-- generation -->
            <select name="generation" id="generation">
                <option value="" disabled selected hidden>Generacja</option>
                <option value="" disabled>Wybierz model</option>
            </select>

            <select name="production_year_from" id="production_year_from">
                <option value="" disabled selected hidden>Rok produkcji (od)</option>
                <option value="2026">2026</option>
                <option value="2025">2025</option>
                <option value="2024">2024</option>
                <option value="2023">2023</option>
                <option value="2022">2022</option>
                <option value="2021">2021</option>
                <option value="2020">2020</option>
                <option value="2019">2019</option>
                <option value="2018">2018</option>
                <option value="2017">2017</option>
            </select>

            <select name="production_year_to" id="production_year_to">
                <option value="" disabled selected hidden>Rok produkcji (do)</option>
                <option value="2026">2026</option>
                <option value="2025">2025</option>
                <option value="2024">2024</option>
                <option value="2023">2023</option>
                <option value="2022">2022</option>
                <option value="2021">2021</option>
                <option value="2020">2020</option>
                <option value="2019">2019</option>
                <option value="2018">2018</option>
                <option value="2017">2017</option>
            </select><br>

            <!-- body_types -->
            <?php
                $stmt = $pdo->query('SELECT body_type_ID, body_type_name FROM body_types ORDER BY body_type_name ASC');
                $body_types = $stmt->fetchAll();
            ?>
            <select name="body_type" id="body_type">
                <option value="" disabled selected hidden>Typ nadwozia</option>
                <?php foreach ($body_types as $body_type):?>
                    <option value="<?= (int) $body_type['body_type_ID'] ?>">
                        <?= htmlspecialchars(translateBodyType((string)$body_type['body_type_name'], ENT_QUOTES, 'UTF-8')) ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <!-- gearbox_types -->
            <?php
                $stmt = $pdo->query('SELECT gearbox_type_ID, gearbox_type_name FROM gearbox_types ORDER BY gearbox_type_name ASC');
                $gearbox_types = $stmt->fetchAll();
            ?>
            <select name="gearbox_type" id="gearbox_type">
                <option value="" disabled selected hidden>Skrzynia biegów</option>
                <?php foreach ($gearbox_types as $gearbox_type):?>
                    <option value="<?= (int) $gearbox_type['gearbox_type_ID'] ?>">
                        <?= htmlspecialchars(translateGearboxType((string)$gearbox_type['gearbox_type_name'], ENT_QUOTES, 'UTF-8')) ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <!-- drivetrains -->
            <?php
                $stmt = $pdo->query('SELECT drivetrain_ID, drivetrain_name FROM drivetrains ORDER BY drivetrain_name ASC');
                $drivetrains = $stmt->fetchAll();
            ?>
            <select name="drivetrain" id="drivetrain">
                <option value="" disabled selected hidden>Napęd</option>
                <?php foreach ($drivetrains as $drivetrain):?>
                    <option value="<?= (int) $drivetrain['drivetrain_ID']?>">
                        <?= strtoupper(htmlspecialchars($drivetrain['drivetrain_name'], ENT_QUOTES, 'UTF-8')) ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <!-- trims -->
            <select name="trim" id="trim">
                <option value="" disabled selected hidden>Wersja wyposażenia</option>
                <option value="" disabled>Wybierz markę</option>
            </select><br>
            
            <!-- power -->
            <input type="number" name="power_from" id="power_from" min="1" max="2000" step="1" placeholder="Moc od">
            <input type="number" name="power_to" id="power_to" min="1" max="2000" step="1" placeholder="Moc do"><br>

            <!-- capacity -->
            <input type="number" name="capacity_from" id="capacity_from" min="100" max="2000" step="1" placeholder="Pojemność od">
            <input type="number" name="capacity_to" id="capacity_to" min="100" max="2000" step="1" placeholder="Pojemność do"><br>

            <!-- torque -->
            <input type="number" name="torque_from" id="torque_from" min="1" max="2000" step="1" placeholder="Moment obrotowy od">
            <input type="number" name="torque_to" id="torque_to" min="1" max="2000" step="1" placeholder="Moment obrotowy do"><br>

            <!-- fuel -->
            <?php
                $stmt = $pdo->query('SELECT fuel_ID, fuel_name FROM fuels ORDER BY fuel_name ASC');
                $fuels = $stmt->fetchAll();
            ?>
            <select name="fuel" id="fuel">
                <option value="" disabled selected hidden>Paliwo</option>
                <?php foreach ($fuels as $fuel):?>
                    <option value="<?= (int) $fuel['fuel_ID']?>">
                        <?= htmlspecialchars(translateFuel((string)$fuel['fuel_name'], ENT_QUOTES, 'UTF-8')) ?>
                    </option>
                <?php endforeach; ?>
            </select>

            <!-- piston_count -->
            <?php
                $stmt = $pdo->query('
                    SELECT piston_count, MIN(engine_type_ID) AS engine_type_ID
                    FROM engine_types
                    WHERE piston_count IS NOT NULL
                    GROUP BY piston_count
                    ORDER BY piston_count ASC
                ');
                $pistons = $stmt->fetchAll(PDO::FETCH_ASSOC);
            ?>
            <select name="piston_count" id="piston_count">
                <option value="" disabled selected hidden>Liczba tłoków</option>
                <?php foreach ($pistons as $piston): ?>
                    <?php $count = (int) $piston['piston_count']; ?>
                    <option value="<?= $count ?>"><?= $count ?></option>
                <?php endforeach; ?>
            </select>

            <!-- piston_layout -->
            <?php
                $stmt = $pdo->query("
                    SELECT piston_layout
                    FROM engine_types
                    WHERE piston_layout IS NOT NULL AND piston_layout <> ''
                    GROUP BY piston_layout
                    ORDER BY piston_layout ASC
                ");
                $layouts = $stmt->fetchAll(PDO::FETCH_COLUMN);
            ?>

            <select name="piston_layout" id="piston_layout">
                <option value="" disabled selected hidden>Układ tłoków</option>
                <?php foreach ($layouts as $layout): ?>
                    <?php $cleanLayout = strtolower(trim($layout)); ?>
                    <option value="<?= htmlspecialchars($cleanLayout, ENT_QUOTES, 'UTF-8') ?>">
                        <?= htmlspecialchars(strtoupper($cleanLayout), ENT_QUOTES, 'UTF-8') ?>
                    </option>
                <?php endforeach; ?>
            </select><br>

            <input type="submit" value="Wyszukaj">
            <input type="reset" value="Zresetuj" id="reset-filters">

        </form>
        
    </div>

    <?php
        require_once __DIR__ . '/results-html/footer.php';
    ?>

</body>
</html>