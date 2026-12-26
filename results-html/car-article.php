<?php if ($carArticleText !== ''): ?>
    <article class="car-article">
        <h3>Opis</h3>
        <div class="car-article-body">
            <?= nl2br(htmlspecialchars($carArticleText, ENT_QUOTES, 'UTF-8')) ?>
        </div>
        <?php if ($carArticleUpdatedAt !== ''): ?>
            <small>Aktualizacja: <?= htmlspecialchars($carArticleUpdatedAt, ENT_QUOTES, 'UTF-8') ?></small>
        <?php endif; ?>
    </article>
<?php endif; ?>