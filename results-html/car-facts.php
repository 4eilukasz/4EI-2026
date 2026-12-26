<?php if ($carFacts !== []): ?>
    <article class="car-facts">
        <h3>Ciekawostki</h3>
        <ul>
            <?php foreach ($carFacts as $fact): // from variable-names.php?>  
                <li>
                    <?php if ($fact['title'] !== ''): ?>
                        <strong><?= htmlspecialchars($fact['title'], ENT_QUOTES, 'UTF-8') ?></strong>
                    <?php endif; ?>
                    <?php if ($fact['text'] !== ''): ?>
                        <p><?= htmlspecialchars($fact['text'], ENT_QUOTES, 'UTF-8') ?></p>
                    <?php endif; ?>
                </li>
            <?php endforeach; ?>
        </ul>
    </article>
<?php endif; ?>