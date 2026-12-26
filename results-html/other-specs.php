<article class="other-specs">
    <h3>Inne informacje</h3>
    <table class="specs-table">
        <thead>
            <tr>
                <th>Nadwozie</th>
                <th>Napęd</th>
                <th>0-100</th>
                <th>Masa</th>
                <th>Liczba drzwi</th>
                <th>Werjsa wyposażenia</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><?= mb_convert_case($bodyTypeLabel, MB_CASE_TITLE, 'UTF-8') ?></td>
                <td><?= mb_strtoupper($driveTrain, 'UTF-8') ?></td>
                <td><?= $zeroToSixty ?> s</td>
                <td><?= round($weightKg) ?> kg</td>
                <td><?= $doorCount ?></td>
                <td><?= mb_strtoupper($carTrim) ?></td>
            </tr>
        </tbody>
    </table>
</article>