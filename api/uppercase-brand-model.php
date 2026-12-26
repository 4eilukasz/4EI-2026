<?php

require __DIR__ . '/../api/variable-names.php';

switch($carBrand){
    case 'bmw':
    case 'bmw alpina':
        $carBrand = mb_strtoupper($carBrand, 'UTF-8');
        break;
    
    default:
        $carBrand = mb_convert_case($carBrand, MB_CASE_TITLE, 'UTF-8');
        break;
}

switch($carModel){
    case 'gtr':
        $carModel = mb_strtoupper($carModel, 'UTF-8');
        break;
    
    default:
        $carModel = mb_convert_case($carModel, MB_CASE_TITLE, 'UTF-8');
}
?>