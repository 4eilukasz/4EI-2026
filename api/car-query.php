<?php
declare(strict_types=1);

function searchCars(PDO $pdo, array $source = []): array
{
    $where = [];
    $params = [];

    $get = static function (string ...$keys) use ($source): ?string {
        foreach ($keys as $key) {
            if (isset($source[$key]) && trim((string) $source[$key]) !== '') {
                return trim((string) $source[$key]);
            }
        }
        return null;
    };

    $exactFilters = [
        ['keys' => ['brand', 'brand_ID'],               'col' => 'b.brand_ID',          'ph' => ':brand_id'],
        ['keys' => ['model', 'model_ID'],               'col' => 'm.model_ID',          'ph' => ':model_id'],
        ['keys' => ['generation', 'generation_ID'],     'col' => 'g.generation_ID',     'ph' => ':generation_id'],
        ['keys' => ['body_type', 'body_type_ID'],       'col' => 'c.body_type_ID',      'ph' => ':body_type_id'],
        ['keys' => ['gearbox_type', 'gearbox_type_ID'], 'col' => 'gbt.gearbox_type_ID', 'ph' => ':gearbox_type_id'],
        ['keys' => ['drivetrain', 'drivetrain_ID'],     'col' => 'c.drivetrain_ID',     'ph' => ':drivetrain_id'],
        ['keys' => ['fuel', 'fuel_ID'],                 'col' => 'e.fuel_ID',           'ph' => ':fuel_id'],
        ['keys' => ['trim', 'trim_ID'],                 'col' => 't.trim_ID',           'ph' => ':trim_id'],
    ];

    foreach ($exactFilters as $filter) {
        $raw = $get(...$filter['keys']);
        if ($raw !== null && ctype_digit($raw) && (int) $raw > 0) {
            $where[] = "{$filter['col']} = {$filter['ph']}";
            $params[$filter['ph']] = (int) $raw;
        }
    }

    $pistonCount = $get('piston_count');
    if ($pistonCount !== null && ctype_digit($pistonCount) && (int) $pistonCount > 0) {
        $where[] = 'et.piston_count = :piston_count';
        $params[':piston_count'] = (int) $pistonCount;
    }

    $pistonLayout = $get('piston_layout');
    if ($pistonLayout !== null) {
        $layout = strtolower(trim($pistonLayout));
        $layoutAliases = [
            'r'       => 'r',
            'i'       => 'r',
            'inline'  => 'r',
            'v'       => 'v',
            'vee'     => 'v',
            'b'       => 'boxer',
            'boxer'   => 'boxer',
            'f'       => 'flat',
            'flat'    => 'flat',
            'w'       => 'w',
        ];

        if (isset($layoutAliases[$layout])) {
            $where[] = 'et.piston_layout = :piston_layout';
            $params[':piston_layout'] = $layoutAliases[$layout];
        }
    }

    $numericRanges = [
        ['prefix' => 'power',    'col' => 'e.power'],
        ['prefix' => 'torque',   'col' => 'e.torque'],
        ['prefix' => 'capacity', 'col' => 'e.capacity'],
    ];

    foreach ($numericRanges as $range) {
        $fromRaw = $get($range['prefix'] . '_from');
        if ($fromRaw !== null && is_numeric($fromRaw)) {
            $ph = ':' . $range['prefix'] . '_from';
            $where[] = "{$range['col']} >= {$ph}";
            $params[$ph] = (float) $fromRaw;
        }

        $toRaw = $get($range['prefix'] . '_to');
        if ($toRaw !== null && is_numeric($toRaw)) {
            $ph = ':' . $range['prefix'] . '_to';
            $where[] = "{$range['col']} <= {$ph}";
            $params[$ph] = (float) $toRaw;
        }
    }

    $yearFromRaw = $get('production_year_from');
    if ($yearFromRaw !== null && ctype_digit($yearFromRaw)) {
        $where[] = '(g.production_year_to IS NULL OR g.production_year_to >= :year_from)';
        $params[':year_from'] = (int) $yearFromRaw;
    }

    $yearToRaw = $get('production_year_to');
    if ($yearToRaw !== null && ctype_digit($yearToRaw)) {
        $where[] = 'g.production_year_from <= :year_to';
        $params[':year_to'] = (int) $yearToRaw;
    }

    $sql = "
        SELECT
            c.car_ID,
            b.brand_ID,
            b.brand_name,
            m.model_ID,
            m.model_name,
            g.generation_ID,
            g.generation_name,
            g.production_year_from,
            g.production_year_to,
            bt.body_type_name,
            e.engine_name,
            e.power,
            e.torque,
            e.capacity,
            e.mileage_average,
            et.piston_count,
            et.piston_layout,
            et.engine_configuration,
            c.msrp_pln,
            f.fuel_name,
            gbt.gearbox_type_name,
            gb.gearbox_name,
            gb.gear_count,
            gb.gearbox_description,
            t.trim_name,
            dt.drivetrain_name,
            c.weight_kg,
            c.zero_to_sixty,
            c.door_count,
            ca.car_article_text,
            ca.car_article_updated_at,
            (
                SELECT gp.generation_photo_path
                FROM generation_photos gp
                WHERE gp.generation_ID = g.generation_ID
                    AND (gp.trim_ID = t.trim_ID OR gp.trim_ID IS NULL)
                    AND (gp.body_type_ID = c.body_type_ID OR gp.body_type_ID IS NULL)
                ORDER BY
                    (gp.trim_ID = t.trim_ID AND gp.body_type_ID = c.body_type_ID) DESC,
                    (gp.trim_ID = t.trim_ID) DESC,
                    (gp.body_type_ID = c.body_type_ID) DESC,
                    gp.trim_ID IS NOT NULL DESC,
                    gp.is_main DESC,
                    gp.photo_ID ASC
                LIMIT 1
            ) AS photo_path
        FROM cars c
        JOIN generations g      ON g.generation_ID = c.generation_ID
        JOIN models m           ON m.model_ID = g.model_ID
        JOIN brands b           ON b.brand_ID = m.brand_ID
        JOIN engines e          ON e.engine_ID = c.engine_ID
        JOIN engine_types et    ON et.engine_type_ID = e.engine_type_ID
        JOIN body_types bt      ON bt.body_type_ID = c.body_type_ID
        JOIN gearboxes gb       ON gb.gearbox_ID = c.gearbox_ID
        JOIN fuels f            ON f.fuel_ID = e.fuel_ID
        JOIN gearbox_types gbt  ON gb.gearbox_type_ID = gbt.gearbox_type_ID
        LEFT JOIN trims t       ON t.trim_ID = c.trim_ID
        JOIN drivetrains dt     ON dt.drivetrain_ID = c.drivetrain_ID
        LEFT JOIN car_articles ca ON ca.car_ID = c.car_ID
    ";

    if ($where !== []) {
        $sql .= ' WHERE ' . implode(' AND ', $where);
    }

    $sql .= ' ORDER BY b.brand_name ASC, m.model_name ASC, g.production_year_from DESC, c.car_ID DESC LIMIT 60';

    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    $cars = $stmt->fetchAll(PDO::FETCH_ASSOC);

    if ($cars === []) {
        return [];
    }

    $carIds = [];
    foreach ($cars as $row) {
        $carIds[] = (int) $row['car_ID'];
    }

    $placeholders = implode(',', array_fill(0, count($carIds), '?'));
    $factsSql = "
        SELECT
            car_ID,
            car_fact_title,
            car_fact_text,
            car_fact_order
        FROM car_facts
        WHERE car_ID IN ($placeholders)
        ORDER BY car_fact_order ASC, car_fact_ID ASC
    ";

    $stmtFacts = $pdo->prepare($factsSql);
    $stmtFacts->execute($carIds);

    $factsByCarId = [];
    foreach ($stmtFacts->fetchAll(PDO::FETCH_ASSOC) as $fact) {
        $factsByCarId[(int) $fact['car_ID']][] = $fact;
    }

    foreach ($cars as &$row) {
        $id = (int) $row['car_ID'];
        if (isset($factsByCarId[$id])) {
            $row['facts'] = $factsByCarId[$id];
        } else {
            $row['facts'] = [];
        }
    }
    unset($row);

    return $cars;
}