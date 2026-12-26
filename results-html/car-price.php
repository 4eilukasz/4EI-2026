<article class="car-price">
    <h3>Orientacyjne ceny samochodu w roku debiutu</h3>
    <table class="specs-table">
        <thead>
            <tr>
                <th>Rok</th>
                <th>PLN</th>
                <th>EUR</th>
                <th>USD</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><?= $productionYearFrom ?></td>
                <td><?= htmlspecialchars($msrpPLN, ENT_QUOTES, 'UTF-8') ?></td>
                <td><?= htmlspecialchars($msrpEURFrom, ENT_QUOTES, 'UTF-8') ?></td>
                <td><?= htmlspecialchars($msrpUSDFrom, ENT_QUOTES, 'UTF-8') ?></td>
            </tr>
        </tbody>
    </table>
</article>