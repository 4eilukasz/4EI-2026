<article class="engine-specs">
    <h3>Informacje o silniku</h3>
    <table class="specs-table">
        <thead>
            <tr>
                <th colspan=5>Silnik</th>
            </tr>
            <tr>
                <th>Nazwa silnika</th>
                <th>Liczba tłoków</th>
                <th>Układ tłoków</th>
                <th>Konfiguracja</th>
                <th>Rodzaj paliwa</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><?= mb_strtoupper($engineName, 'UTF-8') ?></td>
                <td><?= $pistonCount ?></td>
                <td><?= mb_strtoupper($pistonLayout, 'UTF-8') ?></td>
                <td><?= mb_strtoupper($engineConfiguration, 'UTF-8') ?></td>
                <td><?= mb_convert_case($fuelLabel, MB_CASE_TITLE, 'UTF-8') ?></td>
            </tr>
        </tbody>
        <thead>
            <tr>
                <th>Pojemność</th>
                <th colspan=2>Moc (KM/KW)</th>
                <th>Moment obrotowy</th>
                <th>Średnie spalanie</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><?= $engineCapacity ?> cm<sup>3</sup></td>
                <td><?= $enginePowerKM ?> KM</td>
                <td><?= $enginePowerKW ?> KW</td>
                <td><?= $engineTorque ?> NM</td>
                <td><?= $mileageAverage ?> l / 100 km</td>
            </tr>
        </tbody>
    </table>
</article>