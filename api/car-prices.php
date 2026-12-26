<?php

$rateEUR = [
    // Oficjalne średnioroczne kursy NBP od momentu wprowadzenia euro
    '1999' => 4.23, '2000' => 4.01, '2001' => 3.67, '2002' => 3.86, '2003' => 4.40,
    '2004' => 4.53, '2005' => 4.02, '2006' => 3.90, '2007' => 3.78, '2008' => 3.51,
    '2009' => 4.33, '2010' => 3.99, '2011' => 4.12, '2012' => 4.18, '2013' => 4.20,
    '2014' => 4.18, '2015' => 4.18, '2016' => 4.36, '2017' => 4.26, '2018' => 4.26,
    '2019' => 4.30, '2020' => 4.44, '2021' => 4.57, '2022' => 4.69, '2023' => 4.54,
    '2024' => 4.31, '2025' => 4.30, '2026' => 4.30, '2027' => 4.30,
];

$rateUSD = [
    // Lata przed denominacją (przeliczone na nowe PLN: 10 000 PLZ = 1 PLN)
    '1990' => 0.95, '1991' => 1.06, '1992' => 1.36, '1993' => 1.81, '1994' => 2.27,
    // Lata po denominacji (średnioroczne kursy NBP)
    '1995' => 2.42, '1996' => 2.70, '1997' => 3.28, '1998' => 3.49, '1999' => 3.97,
    '2000' => 4.35, '2001' => 4.09, '2002' => 4.08, '2003' => 3.89, '2004' => 3.66,
    '2005' => 3.24, '2006' => 3.10, '2007' => 2.77, '2008' => 2.41, '2009' => 3.12,
    '2010' => 3.02, '2011' => 2.96, '2012' => 3.26, '2013' => 3.16, '2014' => 3.15,
    '2015' => 3.77, '2016' => 3.94, '2017' => 3.78, '2018' => 3.61, '2019' => 3.84,
    '2020' => 3.90, '2021' => 3.86, '2022' => 4.46, '2023' => 4.20, '2024' => 3.98,
    '2025' => 4.05, '2026' => 4.15, '2027' => 4.15,
];

$convertPrices = static function (int $pln, ?string $year, array $rates, string $symbol): string {
    if($year === null || !isset($rates[$year]) || $rates[$year] <= 0){
        return 'Dla samochodu nie ma przelicznika';
    } else{
        $value = round($pln / (float) $rates[$year], -1);   // zaokgraglanie do dziesiatek
        return number_format($value, 0, ',', ' ') . $symbol;
    }
};

if(!empty($car['msrp_pln'])){
    $msrpPLNRaw = $car['msrp_pln'];
    $msrpPLN = number_format($msrpPLNRaw, 0, ',', ' ') . ' zł';

    if(!empty($productionYearFrom)){
        $yearFrom = (string) (int) $productionYearFrom;
    } else{
        $yearFrom = null;
    }

    if(!empty($productionYearTo)){
        $yearTo = (string) (int) $productionYearTo;
    } else{
        $yearTo = date('Y');
    }

    if($yearFrom !== null){
        $msrpEURFrom = $convertPrices($msrpPLNRaw, $yearFrom, $rateEUR, '€');
        $msrpEURTo = $convertPrices($msrpPLNRaw, $yearTo, $rateEUR, '€');

        $msrpUSDFrom = $convertPrices($msrpPLNRaw, $yearFrom, $rateUSD, '$');
        $msrpUSDTo = $convertPrices($msrpPLNRaw, $yearTo, $rateUSD, '$');
    } else{
        $msrpEURFrom = 'Brak ceny';
        $msrpEURTo = 'Brak ceny';
        $msrpUSDFrom = 'Brak ceny';
        $msrpUSDTo = 'Brak ceny';
    }

} else{
    $msrpPLN = 'Nie podano ceny';
    $msrpEURFrom = 'Nie podano ceny';
    $msrpEURTo = 'Nie podano ceny';
    $msrpUSDFrom = 'Nie podano ceny';
    $msrpUSDTo = 'Nie podano ceny';
}

?>