USE cozaszrotpl;

INSERT INTO countries (country_name, country_flag_path)
VALUES
    ('usa', './images/countries/usa-flag.png'),
    ('niemcy', './images/countries/germany-flag.png'),
    ('francja', './images/countries/france-flag.png');

INSERT INTO brands (brand_name, country_ID, brand_description)
VALUES
    ('ford',  (SELECT country_ID FROM countries WHERE country_name = 'usa'),    'Ford to marka założona przez Henryego Ford'),
    ('audi',  (SELECT country_ID FROM countries WHERE country_name = 'niemcy'), 'Audi ma siedzibę w Ingolstadt'),
    ('opel',  (SELECT country_ID FROM countries WHERE country_name = 'niemcy'), 'Założycielem Opla był Adam Opel');

INSERT INTO models (model_name, brand_ID, model_description)
VALUES
    ('mondeo', (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'mondeo to samochód'),
    ('a4',     (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'a4 to jedno z najpopularniejszych modeli Audi'),
    ('astra',  (SELECT brand_ID FROM brands WHERE brand_name = 'opel'), 'astra jest astrą');

INSERT INTO generations (generation_name, model_ID, production_year_from, production_year_to, generation_description)
VALUES
    ('mk5', (SELECT model_ID FROM models WHERE model_name = 'mondeo'), 2015, 2022, 'generacja 5 mondeo 5 generacja mondeo'),
    ('b9',  (SELECT model_ID FROM models WHERE model_name = 'a4'),     2015, 2024, 'b9 to ostatnia generacja legendarnego A4'),
    ('j',   (SELECT model_ID FROM models WHERE model_name = 'astra'),  2012, 2019, 'j');

INSERT INTO trims (brand_ID, trim_name)
VALUES
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'st-line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 's-line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'opel'), 'sport');

INSERT INTO generation_photos (generation_ID, trim_ID, generation_photo_path, is_main)
VALUES
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'), (SELECT trim_ID FROM trims WHERE trim_name = 'st-line'), './images/cars/ford/mondeo/mk5/st-line/ford-mondeo-mk5-st-line-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'), (SELECT trim_ID FROM trims WHERE trim_name = 'st-line'), './images/cars/ford/mondeo/mk5/st-line/ford-mondeo-mk5-st-line-1.png',    FALSE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'), (SELECT trim_ID FROM trims WHERE trim_name = 'st-line'), './images/cars/ford/mondeo/mk5/st-line/ford-mondeo-mk5-st-line-2.png', FALSE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),  (SELECT trim_ID FROM trims WHERE trim_name = 's-line'), './images/cars/audi/a4/b9/s-line/audi-a4-b9-s-line-main.png',  TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),  (SELECT trim_ID FROM trims WHERE trim_name = 's-line'), './images/cars/audi/a4/b9/s-line/audi-a4-b9-s-line-1.png',     FALSE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'j'),   (SELECT trim_ID FROM trims WHERE trim_name = 'sport'), './images/cars/opel/astra/j/sport/opel-astra-j-sport-main.png',   TRUE);

INSERT INTO fuels (fuel_name)
VALUES
    ('diesel'),
    ('benzyna');

INSERT INTO engine_types (piston_count, piston_layout, engine_configuration)
VALUES
    (4,  'r', 'r4'),
    (6,  'v', 'v6'),
    (8,  'v', 'v8'),
    (10, 'v', 'v10'),
    (12, 'v', 'v12'),
    (16, 'w', 'w16');

INSERT INTO engines (engine_name, capacity, power, torque, fuel_ID, engine_type_ID, mileage_city, mileage_route, mileage_average, engine_code, engine_description)
VALUES
    ('2.0 TDCI',           1997, 150, 370, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'diesel'),  (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 6.5, 5.7, 6.0, 't7ce',   'Bez układu hybrydowego'),
    ('35 TFSI',            1984, 150, 270, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'benzyna'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 7.2, 5.7, 6.1, 'dlvb',   ''),
    ('40 TFSI',            1984, 190, 320, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'benzyna'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 7.5, 6.0, 6.2, 'cvkb',   'Bardzo udana jednostka'),
    ('1.6 Twinport ECOTEC',1598, 115, 155, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'benzyna'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 8.0, 6.0, 7.0, 'b16xer', '');

INSERT INTO generations_engines (generation_ID, engine_ID)
VALUES
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'), (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI')),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),  (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI')),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),  (SELECT engine_ID FROM engines WHERE engine_name = '40 TFSI')),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'j'),   (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC'));

INSERT INTO brand_logos (brand_ID, brand_logo_path)
VALUES
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ford'), './images/brand-logos/ford.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'audi'), './images/brand-logos/audi.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'opel'), './images/brand-logos/opel.png');

INSERT INTO body_types (body_type_name)
VALUES
    ('kombi'),
    ('sedan'),
    ('liftback');

INSERT INTO gearbox_types (gearbox_type_name)
VALUES
    ('automatyczna'),
    ('manualna');

INSERT INTO gearboxes (gearbox_type_ID, gearbox_name, gear_count, gearbox_description)
VALUES
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatyczna'), 'powershift', 6, 'Dwusprzęgłowy automatyczny 6-biegowy Powershift'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatyczna'), 's tronic',   7, 'Dwusprzęgłowy automatyczny 7-biegowy s tronic'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'manualna'),     'f17',        5, '5-biegowy manual');

INSERT INTO drivetrains (drivetrain_name)
VALUES
    ('fwd'),
    ('awd'),
    ('rwd');

INSERT INTO cars (generation_ID, engine_ID, body_type_ID, gearbox_ID, drivetrain_ID, drivetrain_description, trim_ID, zero_to_sixty, v_max, weight_kg, door_count, msrp_pln, car_description)
VALUES
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'mk5'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'kombi'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'titanium' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),
        10.0, 208, 1620, 5, 120000, 'Brak kontynuacji Mondeo w Europie'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'b9'),
        (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 's tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 's line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),
        8.9, 225, 1460, 5, 160000, 'A5 zostało nowym A4'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'b9'),
        (SELECT engine_ID FROM engines WHERE engine_name = '40 TFSI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 's tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 's line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),
        7.3, 241, 1480, 5, 185000, 'A5 zostało nowym A4'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'j'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f17'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'opel')),
        12.0, 193, 1400, 4, 80000, 'Astra produkowana jest do dziś'
    );


czy na podstawie tego inserta, tak jak poprzednio, czy moglbys znow zrobic insert okolo 50 modeli samochodow z roznych marek? od cywilnych po hypercary?
ps: sciezki do zdjec wygladaja tak:
countries: ./images/countries/usa-flag.png
generation-photos: ./images/cars/audi/a4/b9/s-line/audi-a4-b9-s-line-main.png (dla main), ./images/cars/audi/a4/b9/s-line/audi-a4-b9-s-line-1.png (dla kolejnych)
brand_logos: ./images/brand-logos/opel.png

jak cos poprawilem kolejnosc tabel i teraz trim jest przed generation_photos. do insertow zwiazanych z trim-name dodawaj mysliniki, np st line to st-line, a do insertow generation_photos dodwaj trim_ID.