<article class="gearbox-specs">
    <h3>Informacje o skrzyni biegów</h3>
    <table class="specs-table">
        <thead>
            <tr>
                <th>Rodzaj</th>
                <th>Nazwa</th>
                <th>Liczba biegów</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><?= mb_convert_case($gearboxTypeLabel, MB_CASE_TITLE, 'UTF-8') ?></td>
                <td><?= mb_convert_case($gearboxName, MB_CASE_TITLE, 'UTF-8') ?></td>
                <td><?= $gearCount ?></td>
            </tr>
        </tbody>
        <thead>
            <tr>
                <th colspan=3>Opis</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td colspan=3><?= ucfirst($gearboxDescription) ?> </td>
            </tr>
        </tbody>
    </table>
</article>