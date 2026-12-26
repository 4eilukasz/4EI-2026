<?php

$photoAlt = strtoupper($carBrand) . ' ' . strtoupper($carModel) . ' ' . strtoupper($carGeneration) . ' ' . strtoupper($carTrim);

?>
<article class="car-card">
    <?php if(!empty($car['photo_path'])): ?>
        <img src="<?= htmlspecialchars($photoPath, ENT_QUOTES, 'UTF-8') ?>"
             alt="<?= 'ZDJĘCIE ' . htmlspecialchars($photoAlt, ENT_QUOTES, 'UTF-8') ?>"
             title="<?= htmlspecialchars($photoAlt, ENT_QUOTES, 'UTF-8') ?>"
             loading="lazy" class="car-img">
    <?php endif; ?>
    <?php
        require __DIR__ . '/../api/uppercase-brand-model.php';
    ?>

    <h2 class="car-name">
        <?= htmlspecialchars($carBrand . ' ' . $carModel . ' ' . strtoupper($carGeneration), ENT_QUOTES, 'UTF-8') ?>
        <?php if ($productionYears !== ''): ?>
            (<?= htmlspecialchars($productionYears, ENT_QUOTES, 'UTF-8') ?>)
        <?php endif; ?>
    </h2>
</article>