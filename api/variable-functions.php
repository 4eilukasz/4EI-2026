<?php

function getCarText(array $car, string $key): string{
    if(isset($car[$key])){
        $value = $car[$key];
    } else{
        $value = '';
    }

    if(is_scalar($value)){
        return (string) $value;
    } else{
        return '';
    }
}

function normalizeCarLabel(string $value): string{
    
    $normalized = mb_strtolower(trim($value), 'UTF-8');
    $normalized = str_replace('-', ' ', $normalized);
    $replaced = preg_replace('/\s+/u', ' ', $normalized);

    if ($replaced !== null) {
        $normalized = $replaced;
    }

    return trim($normalized);
}

function translateFromMap(string $value, array $map): string{
    $key = normalizeCarLabel($value);

    if ($key === '') {
        return '';
    }

    if (isset($map[$key])) {
        return $map[$key];
    } else {
        return $key;
    }
}

function translateBodyType(string $bodyType): string{
    $map = [
        'wagon'     => 'Kombi',
        'sedan'     => 'Sedan',
        'hatchback' => 'Hatchback',
        'liftback'  => 'Liftback',
        'suv'       => 'SUV',
        'coupe'     => 'Coupé',
        'cabrio'    => 'Cabrio',
    ];

    return translateFromMap($bodyType, $map);
}

function translateFuel(string $fuel): string{
    $map = [
        'petrol' => 'Benzyna',
        'diesel' => 'Diesel',
        'hybrid' => 'Hybryda',
    ];

    return translateFromMap($fuel, $map);
}

function translateGearboxType(string $gearboxType): string{
    $map = [
        'automatic' => 'Automatyczna',
        'manual'    => 'Manualna',
    ];

    return translateFromMap($gearboxType, $map);
}

function translateCountry(string $country): string{
    $map = [
        'usa'            => 'USA',
        'germany'        => 'Niemcy',
        'france'         => 'Francja',
        'japan'          => 'Japonia',
        'italy'          => 'Włochy',
        'united kingdom' => 'Wielka Brytania',
        'sweden'         => 'Szwecja',
        'south korea'    => 'Korea Południowa',
        'czechia'        => 'Czechy',
    ];

    return translateFromMap($country, $map);
}

?>