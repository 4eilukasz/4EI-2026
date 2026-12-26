USE cozaszrotpl;

-- 1. Słowniki (klucze techniczne EN + flagi)
INSERT IGNORE INTO countries (country_name, country_flag_path) VALUES
    ('united kingdom', './images/flags/united-kingdom.png'),
    ('italy', './images/flags/italy.png');

INSERT IGNORE INTO fuels (fuel_name) VALUES
    ('petrol');

INSERT IGNORE INTO body_types (body_type_name) VALUES
    ('coupe'),
    ('suv');

INSERT IGNORE INTO gearbox_types (gearbox_type_name) VALUES
    ('automatic');

INSERT IGNORE INTO drivetrains (drivetrain_name) VALUES
    ('awd');

INSERT IGNORE INTO engine_types (piston_count, piston_layout, engine_configuration) VALUES
    (12, 'w', 'W12'),
    (12, 'vee', 'V12'),
    (8, 'vee', 'V8');

-- 2. Marki i logotypy
INSERT IGNORE INTO brands (brand_name, country_ID, brand_description) VALUES
    ('bentley', (SELECT country_ID FROM countries WHERE country_name = 'united kingdom'), 'Brytyjski producent luksusowych samochodów klasy grand tourer.'),
    ('lamborghini', (SELECT country_ID FROM countries WHERE country_name = 'italy'), 'Włoska marka supersamochodów z Sant''Agata Bolognese.'),
    ('aston martin', (SELECT country_ID FROM countries WHERE country_name = 'united kingdom'), 'Brytyjski producent sportowych i luksusowych aut.');

INSERT INTO brand_logos (brand_ID, brand_logo_path)
SELECT b.brand_ID, './images/brand-logos/bentley.png'
FROM brands b
WHERE b.brand_name = 'bentley'
  AND NOT EXISTS (
      SELECT 1 FROM brand_logos bl
      WHERE bl.brand_ID = b.brand_ID AND bl.brand_logo_path = './images/brand-logos/bentley.png'
  );

INSERT INTO brand_logos (brand_ID, brand_logo_path)
SELECT b.brand_ID, './images/brand-logos/lamborghini.png'
FROM brands b
WHERE b.brand_name = 'lamborghini'
  AND NOT EXISTS (
      SELECT 1 FROM brand_logos bl
      WHERE bl.brand_ID = b.brand_ID AND bl.brand_logo_path = './images/brand-logos/lamborghini.png'
  );

INSERT INTO brand_logos (brand_ID, brand_logo_path)
SELECT b.brand_ID, './images/brand-logos/aston-martin.png'
FROM brands b
WHERE b.brand_name = 'aston martin'
  AND NOT EXISTS (
      SELECT 1 FROM brand_logos bl
      WHERE bl.brand_ID = b.brand_ID AND bl.brand_logo_path = './images/brand-logos/aston-martin.png'
  );

-- 3. Modele, generacje i wersje wyposażenia
INSERT IGNORE INTO models (model_name, brand_ID, model_description) VALUES
    ('continental gt', (SELECT brand_ID FROM brands WHERE brand_name = 'bentley'), 'Flagowe luksusowe coupe klasy GT.'),
    ('veneno', (SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), 'Ultra-limitowany hipersamochód zbudowany na 50-lecie marki.'),
    ('dbx', (SELECT brand_ID FROM brands WHERE brand_name = 'aston martin'), 'Pierwszy SUV w historii Astona Martina.');

INSERT IGNORE INTO generations (generation_name, model_ID, production_year_from, production_year_to, generation_description) VALUES
    ('3rd gen', (SELECT model_ID FROM models WHERE model_name = 'continental gt'), 2018, 2024, 'Trzecia generacja Continentala GT oparta na platformie MSB.'),
    ('lp 750-4', (SELECT model_ID FROM models WHERE model_name = 'veneno'), 2013, 2014, 'Ekstremalna ewolucja Aventadora wyprodukowana w śladowej liczbie sztuk.'),
    ('707', (SELECT model_ID FROM models WHERE model_name = 'dbx'), 2022, NULL, 'Wzmocniona, topowa odmiana SUV-a DBX.');

INSERT IGNORE INTO trims (brand_ID, trim_name) VALUES
    ((SELECT brand_ID FROM brands WHERE brand_name = 'bentley'), 'speed'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), 'base'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'aston martin'), '707');

-- 4. Silniki i skrzynie biegów
INSERT IGNORE INTO engines (
    engine_name, capacity, power, torque, fuel_ID, engine_type_ID,
    mileage_city, mileage_route, mileage_average, engine_code, engine_description
) VALUES
    (
        '6.0 w12 tsi', 5950, 659, 900,
        (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'),
        (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'W12'),
        20.10, 10.20, 13.70, 'CYA', 'Podwójnie doładowane W12 — jedna z ostatnich tak dużych jednostek na rynku.'
    ),
    (
        '6.5 v12', 6498, 750, 690,
        (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'),
        (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'V12'),
        24.70, 11.80, 17.20, 'L539', 'Wolnossące V12 o wyjątkowo wysokich obrotach.'
    ),
    (
        '4.0 v8 biturbo', 3982, 707, 900,
        (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'),
        (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'V8'),
        19.00, 11.30, 14.20, 'M177', 'Podwójnie doładowane V8 z większymi turbosprężarkami i nową kalibracją.'
    );

INSERT IGNORE INTO generations_engines (generation_ID, engine_ID) VALUES
    ((SELECT generation_ID FROM generations WHERE generation_name = '3rd gen'), (SELECT engine_ID FROM engines WHERE engine_code = 'CYA')),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'lp 750-4'), (SELECT engine_ID FROM engines WHERE engine_code = 'L539')),
    ((SELECT generation_ID FROM generations WHERE generation_name = '707'), (SELECT engine_ID FROM engines WHERE engine_code = 'M177'));

INSERT IGNORE INTO gearboxes (gearbox_type_ID, gearbox_name, gear_count, gearbox_description) VALUES
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'zf 8-speed dct', 8, 'Dwusprzęgłowa skrzynia o bardzo szybkiej i płynnej zmianie biegów.'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'isr', 7, 'Zautomatyzowana skrzynia jednosprzęgłowa zoptymalizowana pod tor.'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'mct 9-speed', 9, 'Dziewięciobiegowa skrzynia z mokrym sprzęgłem startowym.');

-- 5. Samochody (3 unikalne konfiguracje)
INSERT IGNORE INTO cars (
    generation_ID, engine_ID, body_type_ID, gearbox_ID, drivetrain_ID,
    drivetrain_description, trim_ID, zero_to_sixty, v_max, weight_kg, door_count,
    msrp_usd, msrp_eur, msrp_pln, car_description
) VALUES
    (
        (SELECT generation_ID FROM generations WHERE generation_name = '3rd gen'),
        (SELECT engine_ID FROM engines WHERE engine_code = 'CYA'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8-speed dct'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Aktywny napęd na cztery koła faworyzujący tylną oś.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'speed'),
        3.6, 335.0, 2273.00, 2,
        275000.00, 255000.00, 1250000.00,
        'Połączenie absolutnego luksusu w kabinie z osiągami supersamochodu.'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'lp 750-4'),
        (SELECT engine_ID FROM engines WHERE engine_code = 'L539'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'isr'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Napęd na cztery koła z centralnym sprzęgłem Haldex.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'base'),
        2.8, 355.0, 1450.00, 2,
        4000000.00, 3600000.00, 16000000.00,
        'Ekstremalny hipersamochód skupiony na aerodynamice i wyczynowej lekkości.'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = '707'),
        (SELECT engine_ID FROM engines WHERE engine_code = 'M177'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'mct 9-speed'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Aktywny napęd na cztery koła z możliwością przekazania niemal całego momentu na tył.',
        (SELECT trim_ID FROM trims WHERE trim_name = '707'),
        3.3, 310.0, 2245.00, 5,
        242000.00, 225000.00, 1180000.00,
        'Jeden z najszybszych seryjnych SUV-ów na świecie.'
    );

-- 6. Zdjęcia generacji
INSERT INTO generation_photos (generation_ID, trim_ID, body_type_ID, generation_photo_path, is_main)
SELECT
    g.generation_ID,
    t.trim_ID,
    bt.body_type_ID,
    './images/cars/bentley/continental-gt/3rd-gen/coupe/speed/bentley-continental-gt-3rd-gen-coupe-speed-main.png',
    TRUE
FROM generations g
JOIN trims t ON t.trim_name = 'speed'
JOIN body_types bt ON bt.body_type_name = 'coupe'
WHERE g.generation_name = '3rd gen'
  AND NOT EXISTS (
      SELECT 1 FROM generation_photos gp
      WHERE gp.generation_photo_path = './images/cars/bentley/continental-gt/3rd-gen/coupe/speed/bentley-continental-gt-3rd-gen-coupe-speed-main.png'
  );

INSERT INTO generation_photos (generation_ID, trim_ID, body_type_ID, generation_photo_path, is_main)
SELECT
    g.generation_ID,
    t.trim_ID,
    bt.body_type_ID,
    './images/cars/lamborghini/veneno/lp-750-4/coupe/base/lamborghini-veneno-lp-750-4-coupe-base-main.png',
    TRUE
FROM generations g
JOIN trims t ON t.trim_name = 'base'
JOIN body_types bt ON bt.body_type_name = 'coupe'
WHERE g.generation_name = 'lp 750-4'
  AND NOT EXISTS (
      SELECT 1 FROM generation_photos gp
      WHERE gp.generation_photo_path = './images/cars/lamborghini/veneno/lp-750-4/coupe/base/lamborghini-veneno-lp-750-4-coupe-base-main.png'
  );

INSERT INTO generation_photos (generation_ID, trim_ID, body_type_ID, generation_photo_path, is_main)
SELECT
    g.generation_ID,
    t.trim_ID,
    bt.body_type_ID,
    './images/cars/aston-martin/dbx/707/suv/707/aston-martin-dbx-707-suv-707-main.png',
    TRUE
FROM generations g
JOIN trims t ON t.trim_name = '707'
JOIN body_types bt ON bt.body_type_name = 'suv'
WHERE g.generation_name = '707'
  AND NOT EXISTS (
      SELECT 1 FROM generation_photos gp
      WHERE gp.generation_photo_path = './images/cars/aston-martin/dbx/707/suv/707/aston-martin-dbx-707-suv-707-main.png'
  );

-- 7. Ciekawostki (po 2 na samochód)
INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Obrotowy wyświetlacz na desce', 'Wnętrze oferuje obrotowy panel, który pozwala zamienić ekran multimediów w trzy analogowe zegary lub czystą powierzchnię drewna.', 1
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '3rd gen';

INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Skretna tylna oś', 'Wersja Speed jako pierwsza w historii tego modelu otrzymała system czterech kół skrętnych oraz elektroniczny dyferencjał.', 2
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '3rd gen';

INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Ekstremalna limitacja', 'Zbudowano jedynie 4 egzemplarze wersji coupe (w tym 3 na sprzedaż) oraz 9 sztuk roadstera.', 1
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = 'lp 750-4';

INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Imię słynnego byka', 'Nazwa Veneno pochodzi od jednego z najsilniejszych i najszybszych byków biorących udział w corridach w początkach XX wieku.', 2
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = 'lp 750-4';

INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Liczba w nazwie to moc', 'Oznaczenie 707 odnosi się bezpośrednio do mocy silnika wyrażonej w koniach mechanicznych (707 PS).', 1
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '707';

INSERT INTO car_facts (car_ID, car_fact_title, car_fact_text, car_fact_order)
SELECT c.car_ID, 'Węglowo-ceramiczne hamulce', 'DBX 707 ma seryjnie ogromne tarcze hamulcowe z węglika krzemu, które pozwalają zaoszczędzić ponad 40 kg masy nieresorowanej.', 2
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '707';

-- 8. Artykuły (po 1 na samochód)
INSERT INTO car_articles (car_ID, car_article_text, car_article_updated_at)
SELECT
    c.car_ID,
    'Bentley Continental GT Speed trzeciej generacji to ukoronowanie epoki silników dwunastocylindrowych w brytyjskiej marce. Łączy ręcznie wykończoną kabinę z imponującą dynamiką jazdy.',
    '2026-12-25'
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '3rd gen';

INSERT INTO car_articles (car_ID, car_article_text, car_article_updated_at)
SELECT
    c.car_ID,
    'Lamborghini Veneno powstało jako bezkompromisowy prototyp z homologacją drogową, świętujący 50-lecie istnienia marki. Jego nadwozie z włókna węglowego podporządkowano wyłącznie dociskowi aerodynamicznemu.',
    '2026-12-25'
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = 'lp 750-4';

INSERT INTO car_articles (car_ID, car_article_text, car_article_updated_at)
SELECT
    c.car_ID,
    'Aston Martin DBX 707 udowadnia, że duży SUV może prowadzić się pewnie i ostro jak samochód sportowy. Przekalibrowane zawieszenie, mocniejsze V8 i nowa skrzynia biegów stawiają go w ścisłej czołówce segmentu.',
    '2026-12-25'
FROM cars c
JOIN generations g ON g.generation_ID = c.generation_ID
WHERE g.generation_name = '707';