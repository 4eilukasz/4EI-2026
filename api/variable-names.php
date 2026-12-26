<?php

// // basic info
// $photoPath = trim(getCarText($car, 'photo_path'));
// $carBrand = normalizeCarLabel(getCarText($car, 'brand_name'));
// $carModel = normalizeCarLabel(getCarText($car, 'model_name'));
// $carGeneration = normalizeCarLabel(getCarText($car, 'generation_name'));
// // engine
// $engineName = normalizeCarLabel(getCarText($car, 'engine_name'));
// $pistonCount = normalizeCarLabel(getCarText($car, 'piston_count'));
// $pistonLayout = normalizeCarLabel(getCarText($car, 'piston_layout'));
// $engineConfiguration = normalizeCarLabel(getCarText($car, 'engine_configuration'));
// $fuel = normalizeCarLabel(getCarText($car, 'fuel_name'));
// $engineCapacity = normalizeCarLabel(getCarText($car, 'capacity'));
// $enginePowerKM = normalizeCarLabel(getCarText($car, 'power'));
// $enginePowerKW = round($enginePowerKM * 0.7355, 1);
// $engineTorque = normalizeCarLabel(getCarText($car, 'torque'));
// $mileageAverage = normalizeCarLabel(getCarText($car, 'mileage_average'));
// // gearbox
// $gearboxType = normalizeCarLabel(getCarText($car, 'gearbox_type_name'));
// $gearboxName = normalizeCarLabel(getCarText($car, 'gearbox_name'));
// $gearCount = normalizeCarLabel(getCarText($car, 'gear_count'));
// $gearboxDescription = normalizeCarLabel(getCarText($car, 'gearbox_description'));
// // other specs
// $bodyType = normalizeCarLabel(getCarText($car, 'body_type_name'));
// $driveTrain = normalizeCarLabel(getCarText($car, 'drivetrain_name'));
// $zeroToSixty = normalizeCarLabel(getCarText($car, 'zero_to_sixty'));
// $weightKg = normalizeCarLabel(getCarText($car, 'weight_kg'));
// $doorCount = normalizeCarLabel(getCarText($car, 'door_count'));
// $carTrim = normalizeCarLabel(getCarText($car, 'trim_name'));

// basic info
$photoPath = trim(getCarText($car, 'photo_path'));
$carBrand = normalizeCarLabel(getCarText($car, 'brand_name'));
$carModel = normalizeCarLabel(getCarText($car, 'model_name'));
$carGeneration = normalizeCarLabel(getCarText($car, 'generation_name'));

// engine
$engineName = normalizeCarLabel(getCarText($car, 'engine_name'));
$pistonCount = normalizeCarLabel(getCarText($car, 'piston_count'));
$pistonLayout = normalizeCarLabel(getCarText($car, 'piston_layout'));
$engineConfiguration = normalizeCarLabel(getCarText($car, 'engine_configuration'));
$fuel = normalizeCarLabel(getCarText($car, 'fuel_name'));   // angielska nazwa
$fuelLabel = translateFuel($fuel);  // polska nazwa
$engineCapacity = normalizeCarLabel(getCarText($car, 'capacity'));
$enginePowerKM = normalizeCarLabel(getCarText($car, 'power'));
$enginePowerKW = round((float) $enginePowerKM * 0.7355, 1);
$engineTorque = normalizeCarLabel(getCarText($car, 'torque'));
$mileageAverage = normalizeCarLabel(getCarText($car, 'mileage_average'));

// gearbox
$gearboxType = normalizeCarLabel(getCarText($car, 'gearbox_type_name'));
$gearboxTypeLabel = translateGearboxType($gearboxType);
$gearboxName = normalizeCarLabel(getCarText($car, 'gearbox_name'));
$gearCount = normalizeCarLabel(getCarText($car, 'gear_count'));
$gearboxDescription = getCarText($car, 'gearbox_description');

// other specs
$bodyType = normalizeCarLabel(getCarText($car, 'body_type_name'));
$bodyTypeLabel = translateBodyType($bodyType);
$driveTrain = normalizeCarLabel(getCarText($car, 'drivetrain_name'));
$zeroToSixty = normalizeCarLabel(getCarText($car, 'zero_to_sixty'));
$weightKg = normalizeCarLabel(getCarText($car, 'weight_kg'));
$doorCount = normalizeCarLabel(getCarText($car, 'door_count'));
$carTrim = normalizeCarLabel(getCarText($car, 'trim_name'));

// car articles
$carArticleText = trim(getCarText($car, 'car_article_text'));
$carArticleUpdatedAt = trim(getCarText($car, 'car_article_updated_at'));

// car facts
$carFacts = [];
if (isset($car['facts']) && is_array($car['facts'])) {
    foreach ($car['facts'] as $fact) {
        if (!is_array($fact)) {
            continue;
        }

        $title = trim(getCarText($fact, 'car_fact_title'));
        $text = trim(getCarText($fact, 'car_fact_text'));

        if ($title !== '' || $text !== '') {
            $carFacts[] = [
                'title' => $title,
                'text'  => $text,
                'order' => (int) getCarText($fact, 'car_fact_order'),
            ];
        }
    }
}

?>