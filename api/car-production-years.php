<?php

$productionYearFrom = null;
$productionYearTo = null;
$productionYears = '';

if(isset($car['production_year_from'])){
    $productionYearFromRaw = $car['production_year_from'];
} else{
    $productionYearFromRaw = null;
}

if(isset($car['production_year_to'])){
    $productionYearToRaw = $car['production_year_to'];
} else{
    $productionYearToRaw = null;
}

if(!empty($productionYearFromRaw) || !empty($productionYearToRaw)){

    if(!empty($productionYearFromRaw)){
        $productionYearFrom = (int) $productionYearFromRaw;
    } // bez else, bo jest zdeklarowane na samej gorze

    if(!empty($productionYearToRaw)){
        $productionYearTo = (int) $productionYearToRaw;
    }

    if($productionYearFrom === $productionYearTo){
        $productionYears = (string) $productionYearFrom;
    } elseif($productionYearTo === null){
        $productionYears = "{$productionYearFrom}-obecnie";
    } elseif($productionYearFrom === null){
        $productionYears = "od początku-{$productionYearTo}";
    } else{
        $productionYears = "{$productionYearFrom}-{$productionYearTo}";
    }
}

?>