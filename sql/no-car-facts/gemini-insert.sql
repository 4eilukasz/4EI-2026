USE cozaszrotpl;

-- 1. KRAJE
INSERT INTO countries (country_name, country_flag_path)
VALUES
    ('usa',             './images/countries/usa-flag.png'),
    ('germany',          './images/countries/germany-flag.png'),
    ('france',         './images/countries/france-flag.png'),
    ('japonia',         './images/countries/japan-flag.png'),
    ('italy',          './images/countries/italy-flag.png'),
    ('united kingdom', './images/countries/uk-flag.png'),
    ('sweden',         './images/countries/sweden-flag.png'),
    ('south korea',       './images/countries/south-korea-flag.png'),
    ('chechia',          './images/countries/czechia-flag.png');

-- 2. MARKI (18 marek -> 50 modeli)
INSERT INTO brands (brand_name, country_ID, brand_description)
VALUES
    ('ford',        (SELECT country_ID FROM countries WHERE country_name = 'usa'),             'Amerykańsko-europejski producent aut osobowych i użytkowych.'),
    ('audi',        (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Marka z Ingolstadt znana z napędów quattro i modeli RS.'),
    ('opel',        (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Niemiecki producent aut popularnych i kompaktowych.'),
    ('volkswagen',  (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Koncern z Wolfsburga, twórca Golfa i Passata.'),
    ('bmw',         (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Bawarski producent samochodów sportowych i limuzyn.'),
    ('mercedes',    (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Marka ze Stuttgartu słynąca z luksusu i modeli AMG.'),
    ('porsche',     (SELECT country_ID FROM countries WHERE country_name = 'germany'),          'Producent aut sportowych z Zuffenhausen.'),
    ('toyota',      (SELECT country_ID FROM countries WHERE country_name = 'japonia'),         'Japoński gigant motoryzacji, lider hybryd i niezawodności.'),
    ('honda',       (SELECT country_ID FROM countries WHERE country_name = 'japonia'),         'Japońska marka znana z silników VTEC i modeli Type R.'),
    ('nissan',      (SELECT country_ID FROM countries WHERE country_name = 'japonia'),         'Producent aut miejskich, SUV-ów oraz GT-R.'),
    ('hyundai',     (SELECT country_ID FROM countries WHERE country_name = 'south korea'),       'Koreański producent rozwijający linię N oraz auta EV.'),
    ('skoda',       (SELECT country_ID FROM countries WHERE country_name = 'chechia'),          'Czeska marka z grupy VAG stawiająca na praktyczność.'),
    ('peugeot',     (SELECT country_ID FROM countries WHERE country_name = 'france'),         'Francuski producent znany z i-Cockpit i modeli GTI/PSE.'),
    ('volvo',       (SELECT country_ID FROM countries WHERE country_name = 'sweden'),         'Szwedzka marka kojarzona z bezpieczeństwem.'),
    ('ferrari',     (SELECT country_ID FROM countries WHERE country_name = 'italy'),          'Legendarny producent supersamochodów z Maranello.'),
    ('lamborghini', (SELECT country_ID FROM countries WHERE country_name = 'italy'),          'Włoska marka supersamochodów i SUV-ów z Sant’Agata Bolognese.'),
    ('bugatti',     (SELECT country_ID FROM countries WHERE country_name = 'france'),         'Producent hipersamochodów z Molsheim.'),
    ('mclaren',     (SELECT country_ID FROM countries WHERE country_name = 'united kingdom'), 'Brytyjski producent lekkich supersamochodów i hypercarów.');

-- 3. LOGA MAREK
INSERT INTO brand_logos (brand_ID, brand_logo_path)
VALUES
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ford'),        './images/brand-logos/ford.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'audi'),        './images/brand-logos/audi.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'opel'),        './images/brand-logos/opel.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen'),  './images/brand-logos/volkswagen.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'bmw'),         './images/brand-logos/bmw.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'mercedes'),    './images/brand-logos/mercedes.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'porsche'),     './images/brand-logos/porsche.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'toyota'),      './images/brand-logos/toyota.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'honda'),       './images/brand-logos/honda.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'nissan'),      './images/brand-logos/nissan.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'hyundai'),     './images/brand-logos/hyundai.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'skoda'),       './images/brand-logos/skoda.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'peugeot'),     './images/brand-logos/peugeot.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'volvo'),       './images/brand-logos/volvo.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ferrari'),     './images/brand-logos/ferrari.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), './images/brand-logos/lamborghini.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'bugatti'),     './images/brand-logos/bugatti.png'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'mclaren'),     './images/brand-logos/mclaren.png');

-- 4. SŁOWNIKI TECHNICZNE
INSERT INTO fuels (fuel_name)
VALUES ('diesel'), ('petrol'), ('hybrid');

INSERT INTO engine_types (piston_count, piston_layout, engine_configuration)
VALUES
    (3,  'r', 'r3'),
    (4,  'r', 'r4'),
    (6,  'r', 'r6'),
    (6,  'v', 'v6'),
    (8,  'v', 'v8'),
    (10, 'v', 'v10'),
    (12, 'v', 'v12'),
    (16, 'w', 'w16');

INSERT INTO body_types (body_type_name)
VALUES ('hatchback'), ('wagon'), ('sedan'), ('liftback'), ('suv'), ('coupe'), ('cabrio');

INSERT INTO gearbox_types (gearbox_type_name)
VALUES ('automatic'), ('manual');

INSERT INTO gearboxes (gearbox_type_ID, gearbox_name, gear_count, gearbox_description)
VALUES
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'powershift',  6, 'Dwusprzęgłowy automat 6-biegowy Powershift'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 's tronic',    7, 'Dwusprzęgłowy automat 7-biegowy S tronic'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'manual'),     'f17',        5, 'Manualna 5-biegowa'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'dsg dq250',   6, 'Dwusprzęgłowy automat 6-biegowy DSG'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'zf 8hp',      8, 'Klasyczny automat 8-biegowy ZF'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), '9g tronic',   9, 'Automat 9-biegowy Mercedes'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'pdk 8',       8, 'Dwusprzęgłowy automat 8-biegowy Porsche PDK'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'manual'),     'gr manual 6',6, 'Manualna 6-biegowa sportowa'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'dct 7',       7, 'Dwusprzęgłowy automat 7-biegowy'),
    ((SELECT gearbox_type_ID FROM gearbox_types WHERE gearbox_type_name = 'automatic'), 'f1 dct 8',    8, 'Dwusprzęgłowy automat 8-biegowy Ferrari');

INSERT INTO drivetrains (drivetrain_name)
VALUES ('fwd'), ('awd'), ('rwd');

-- 5. WERSJE WYPOSAŻENIA (bez myślników + brand_ID)
INSERT INTO trims (brand_ID, trim_name)
VALUES
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ford'),        'st line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ford'),        'titanium'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'audi'),        's line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'audi'),        'rs'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'opel'),        'sport'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen'),  'r line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'bmw'),         'm sport'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'mercedes'),    'amg line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'porsche'),     'gt3'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'toyota'),      'gr sport'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'honda'),       'type r'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'nissan'),      'nismo'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'hyundai'),     'n line'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'skoda'),       'rs'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'peugeot'),     'gt'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'volvo'),       'r design'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'ferrari'),     'assetto fiorano'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), 'lp'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'bugatti'),     'pur sport'),
    ((SELECT brand_ID FROM brands WHERE brand_name = 'mclaren'),     'spider');

-- 6. MODELE (50 modeli, bez myślników)
INSERT INTO models (model_name, brand_ID, model_description)
VALUES
    -- Ford (5)
    ('fiesta',      (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'Kompaktowy hatchback.'),
    ('focus',       (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'Popularny kompakt.'),
    ('mondeo',      (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'Auto klasy średniej.'),
    ('mustang',     (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'Ikoniczny muscle car.'),
    ('ranger',      (SELECT brand_ID FROM brands WHERE brand_name = 'ford'), 'Pickup.'),
    -- Audi (5)
    ('a3',          (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'Kompakt premium.'),
    ('a4',          (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'Klasa średnia premium.'),
    ('a6',          (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'Klasa wyższa.'),
    ('rs6',         (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'Superszybkie wagon.'),
    ('q8',          (SELECT brand_ID FROM brands WHERE brand_name = 'audi'), 'SUV coupe.'),
    -- Opel (2)
    ('corsa',       (SELECT brand_ID FROM brands WHERE brand_name = 'opel'), 'Auto miejskie.'),
    ('astra',       (SELECT brand_ID FROM brands WHERE brand_name = 'opel'), 'Kompakt Opla.'),
    -- Volkswagen (3)
    ('polo',        (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen'), 'Auto miejskie VW.'),
    ('golf',        (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen'), 'Wzorzec kompaktu.'),
    ('passat',      (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen'), 'Auto rodzinne klasy średniej.'),
    -- BMW (3)
    ('seria 3',     (SELECT brand_ID FROM brands WHERE brand_name = 'bmw'), 'Sportowa limuzyna.'),
    ('seria 5',     (SELECT brand_ID FROM brands WHERE brand_name = 'bmw'), 'Limuzyna klasy wyższej.'),
    ('m4',          (SELECT brand_ID FROM brands WHERE brand_name = 'bmw'), 'Coupe o wysokich osiągach.'),
    -- Mercedes (3)
    ('klasa c',     (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes'), 'Klasa średnia premium.'),
    ('klasa e',     (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes'), 'Klasa wyższa.'),
    ('amg gt',      (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes'), 'Dwumiejscowe coupe AMG.'),
    -- Porsche (3)
    ('911',         (SELECT brand_ID FROM brands WHERE brand_name = 'porsche'), 'Legendarne coupe z silnikiem z tyłu.'),
    ('cayenne',     (SELECT brand_ID FROM brands WHERE brand_name = 'porsche'), 'Sportowy SUV.'),
    ('taycan',      (SELECT brand_ID FROM brands WHERE brand_name = 'porsche'), 'Elektryczno-sportowy sedan.'),
    -- Toyota (4)
    ('yaris',       (SELECT brand_ID FROM brands WHERE brand_name = 'toyota'), 'Auto miejskie i GR.'),
    ('corolla',     (SELECT brand_ID FROM brands WHERE brand_name = 'toyota'), 'Najpopularniejszy kompakt świata.'),
    ('camry',       (SELECT brand_ID FROM brands WHERE brand_name = 'toyota'), 'Sedan klasy średniej.'),
    ('supra',       (SELECT brand_ID FROM brands WHERE brand_name = 'toyota'), 'Coupe z napędem na tył.'),
    -- Honda (2)
    ('civic',       (SELECT brand_ID FROM brands WHERE brand_name = 'honda'), 'Kompakt z charakterem.'),
    ('accord',      (SELECT brand_ID FROM brands WHERE brand_name = 'honda'), 'Klasa średnia Hondy.'),
    -- Nissan (2)
    ('qashqai',     (SELECT brand_ID FROM brands WHERE brand_name = 'nissan'), 'Crossover.'),
    ('gt r',        (SELECT brand_ID FROM brands WHERE brand_name = 'nissan'), 'Supersamochód AWD.'),
    -- Hyundai (2)
    ('i30',         (SELECT brand_ID FROM brands WHERE brand_name = 'hyundai'), 'Kompakt także w wersji N.'),
    ('ioniq 5',     (SELECT brand_ID FROM brands WHERE brand_name = 'hyundai'), 'Nowoczesny crossover.'),
    -- Skoda (2)
    ('octavia',     (SELECT brand_ID FROM brands WHERE brand_name = 'skoda'), 'Bestseller segmentu C.'),
    ('superb',      (SELECT brand_ID FROM brands WHERE brand_name = 'skoda'), 'Przestronna flagowa Skoda.'),
    -- Peugeot (2)
    ('208',         (SELECT brand_ID FROM brands WHERE brand_name = 'peugeot'), 'Auto miejskie.'),
    ('508',         (SELECT brand_ID FROM brands WHERE brand_name = 'peugeot'), 'Stylowy liftback/wagon.'),
    -- Volvo (2)
    ('xc60',        (SELECT brand_ID FROM brands WHERE brand_name = 'volvo'), 'Rodzinny SUV.'),
    ('v90',         (SELECT brand_ID FROM brands WHERE brand_name = 'volvo'), 'Duże kombi.'),
    -- Ferrari (3)
    ('296 gtb',     (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari'), 'Hybrydowe Berlinetta.'),
    ('sf90',        (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari'), 'Hybrydowy hypercar.'),
    ('812',         (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari'), 'Wolnossące V12.'),
    -- Lamborghini (2)
    ('huracan',     (SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), 'Supersamochód V10.'),
    ('revuelto',    (SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini'), 'Hybrydowe V12 HPEV.'),
    -- Bugatti (2)
    ('chiron',      (SELECT brand_ID FROM brands WHERE brand_name = 'bugatti'), 'Hypercar z silnikiem W16.'),
    ('tourbillon',  (SELECT brand_ID FROM brands WHERE brand_name = 'bugatti'), 'Nowa era hypercarów Bugatti.'),
    -- McLaren (3)
    ('750s',        (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren'), 'Lekki supersamochód.'),
    ('p1',          (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren'), 'Hybrydowy hypercar.'),
    ('artura',      (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren'), 'Hybrydowe coupe V6.'),
    ('m3',          (SELECT brand_ID FROM brands WHERE brand_name = 'bmw'),     'Sportowa limuzyna i wagon dywizji M.');

-- 7. GENERACJE (50 generacji, bez myślników)
INSERT INTO generations (generation_name, model_ID, production_year_from, production_year_to, generation_description)
VALUES
    ('mk8',        (SELECT model_ID FROM models WHERE model_name = 'fiesta'),      2017, 2023, 'Ósma generacja Fiesty.'),
    ('mk4',        (SELECT model_ID FROM models WHERE model_name = 'focus'),       2018, 2025, 'Czwarta generacja Focusa.'),
    ('mk5',        (SELECT model_ID FROM models WHERE model_name = 'mondeo'),      2015, 2022, 'Piąta generacja Mondeo.'),
    ('s550',       (SELECT model_ID FROM models WHERE model_name = 'mustang'),     2015, 2023, 'Szósta generacja Mustanga.'),
    ('t6',         (SELECT model_ID FROM models WHERE model_name = 'ranger'),      2011, 2022, 'Ranger T6.'),
    ('8v',         (SELECT model_ID FROM models WHERE model_name = 'a3'),          2012, 2020, 'A3 8V.'),
    ('b9',         (SELECT model_ID FROM models WHERE model_name = 'a4'),          2015, 2024, 'A4 B9.'),
    ('c8',         (SELECT model_ID FROM models WHERE model_name = 'a6'),          2018, NULL, 'A6 C8.'),
    ('c8 rs',      (SELECT model_ID FROM models WHERE model_name = 'rs6'),         2019, NULL, 'RS6 Avant C8.'),
    ('4m',         (SELECT model_ID FROM models WHERE model_name = 'q8'),          2018, NULL, 'Audi Q8 4M.'),
    ('f',          (SELECT model_ID FROM models WHERE model_name = 'corsa'),       2019, NULL, 'Corsa F.'),
    ('j',          (SELECT model_ID FROM models WHERE model_name = 'astra'),       2012, 2019, 'Astra J.'),
    ('aw',         (SELECT model_ID FROM models WHERE model_name = 'polo'),        2017, NULL, 'Polo AW.'),
    ('mk8 vw',     (SELECT model_ID FROM models WHERE model_name = 'golf'),        2019, NULL, 'Golf 8.'),
    ('b8',         (SELECT model_ID FROM models WHERE model_name = 'passat'),      2014, 2023, 'Passat B8.'),
    ('g20',        (SELECT model_ID FROM models WHERE model_name = 'seria 3'),     2018, NULL, 'BMW Serii 3 G20.'),
    ('g30',        (SELECT model_ID FROM models WHERE model_name = 'seria 5'),     2016, 2023, 'BMW Serii 5 G30.'),
    ('g82',        (SELECT model_ID FROM models WHERE model_name = 'm4'),          2020, NULL, 'BMW M4 G82.'),
    ('w205',       (SELECT model_ID FROM models WHERE model_name = 'klasa c'),     2014, 2021, 'Klasa C W205.'),
    ('w213',       (SELECT model_ID FROM models WHERE model_name = 'klasa e'),     2016, 2023, 'Klasa E W213.'),
    ('c190',       (SELECT model_ID FROM models WHERE model_name = 'amg gt'),      2014, 2021, 'AMG GT C190.'),
    ('992',        (SELECT model_ID FROM models WHERE model_name = '911'),         2019, NULL, 'Porsche 911 992.'),
    ('e3',         (SELECT model_ID FROM models WHERE model_name = 'cayenne'),     2017, NULL, 'Cayenne E3.'),
    ('j1',         (SELECT model_ID FROM models WHERE model_name = 'taycan'),      2019, NULL, 'Taycan J1.'),
    ('xp210',      (SELECT model_ID FROM models WHERE model_name = 'yaris'),       2020, NULL, 'Yaris XP210.'),
    ('e210',       (SELECT model_ID FROM models WHERE model_name = 'corolla'),     2018, NULL, 'Corolla E210.'),
    ('xv70',       (SELECT model_ID FROM models WHERE model_name = 'camry'),       2017, 2024, 'Camry XV70.'),
    ('a90',        (SELECT model_ID FROM models WHERE model_name = 'supra'),       2019, NULL, 'GR Supra A90.'),
    ('fk8',        (SELECT model_ID FROM models WHERE model_name = 'civic'),       2017, 2021, 'Civic FK8.'),
    ('cv',         (SELECT model_ID FROM models WHERE model_name = 'accord'),      2017, 2022, 'Accord CV.'),
    ('j12',        (SELECT model_ID FROM models WHERE model_name = 'qashqai'),     2021, NULL, 'Qashqai J12.'),
    ('r35',        (SELECT model_ID FROM models WHERE model_name = 'gt r'),        2007, 2024, 'Nissan GT-R R35.'),
    ('pd',         (SELECT model_ID FROM models WHERE model_name = 'i30'),         2016, NULL, 'Hyundai i30 PD.'),
    ('ne',         (SELECT model_ID FROM models WHERE model_name = 'ioniq 5'),     2021, NULL, 'Ioniq 5 NE.'),
    ('nx',         (SELECT model_ID FROM models WHERE model_name = 'octavia'),     2019, NULL, 'Octavia IV.'),
    ('b8 skoda',   (SELECT model_ID FROM models WHERE model_name = 'superb'),      2015, 2023, 'Superb III.'),
    ('p21',        (SELECT model_ID FROM models WHERE model_name = '208'),         2019, NULL, 'Peugeot 208 II.'),
    ('r83',        (SELECT model_ID FROM models WHERE model_name = '508'),         2018, NULL, 'Peugeot 508 II.'),
    ('spa',        (SELECT model_ID FROM models WHERE model_name = 'xc60'),        2017, NULL, 'XC60 SPA.'),
    ('spa v90',    (SELECT model_ID FROM models WHERE model_name = 'v90'),         2016, NULL, 'V90 SPA.'),
    ('gtb gen1',   (SELECT model_ID FROM models WHERE model_name = '296 gtb'),     2021, NULL, '296 GTB.'),
    ('stradale',   (SELECT model_ID FROM models WHERE model_name = 'sf90'),        2019, NULL, 'SF90 Stradale.'),
    ('superfast',  (SELECT model_ID FROM models WHERE model_name = '812'),         2017, 2024, '812 Superfast.'),
    ('lp640',      (SELECT model_ID FROM models WHERE model_name = 'huracan'),     2014, 2024, 'Huracán LP640.'),
    ('lb744',      (SELECT model_ID FROM models WHERE model_name = 'revuelto'),    2023, NULL, 'Revuelto LB744.'),
    ('chiron gen1',(SELECT model_ID FROM models WHERE model_name = 'chiron'),      2016, 2024, 'Chiron.'),
    ('v16 gen1',   (SELECT model_ID FROM models WHERE model_name = 'tourbillon'),  2024, NULL, 'Tourbillon.'),
    ('750s gen1',  (SELECT model_ID FROM models WHERE model_name = '750s'),        2023, NULL, '750S.'),
    ('p1 gen1',    (SELECT model_ID FROM models WHERE model_name = 'p1'),          2013, 2015, 'P1.'),
    ('artura gen1',(SELECT model_ID FROM models WHERE model_name = 'artura'),      2022, NULL, 'Artura.'),
    ('g80',        (SELECT model_ID FROM models WHERE model_name = 'm3'),          2020, NULL, 'BMW M3 G80 / G81.');


-- 8. ZDJĘCIA GENERACJI + TRIM_ID + BODY_TYPE_ID
INSERT INTO generation_photos (generation_ID, trim_ID, body_type_ID, generation_photo_path, is_main)
VALUES
    -- Ford Mondeo Mk5 ST-Line: wagon (wagon) + sedan
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'),    (SELECT trim_ID FROM trims WHERE trim_name = 'st line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'), './images/cars/ford/mondeo/mk5/wagon/st-line/ford-mondeo-mk5-wagon-st-line-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'),    (SELECT trim_ID FROM trims WHERE trim_name = 'st line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'), './images/cars/ford/mondeo/mk5/wagon/st-line/ford-mondeo-mk5-wagon-st-line-1.png',    FALSE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'),    (SELECT trim_ID FROM trims WHERE trim_name = 'st line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'), './images/cars/ford/mondeo/mk5/sedan/st-line/ford-mondeo-mk5-sedan-st-line-main.png', TRUE),

    -- Audi A4 B9 S-Line: sedan + wagon (wagon)
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),     (SELECT trim_ID FROM trims WHERE trim_name = 's line'  AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'), './images/cars/audi/a4/b9/sedan/s-line/audi-a4-b9-sedan-s-line-main.png',         TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),     (SELECT trim_ID FROM trims WHERE trim_name = 's line'  AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'), './images/cars/audi/a4/b9/sedan/s-line/audi-a4-b9-sedan-s-line-1.png',          FALSE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),     (SELECT trim_ID FROM trims WHERE trim_name = 's line'  AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'), './images/cars/audi/a4/b9/wagon/s-line/audi-a4-b9-wagon-s-line-main.png',         TRUE),

    -- BMW Seria 3 G20 M Sport: sedan + wagon (wagon)
    ((SELECT generation_ID FROM generations WHERE generation_name = 'g20'),    (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),  (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'), './images/cars/bmw/seria-3/g20/sedan/m-sport/bmw-seria-3-g20-sedan-m-sport-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'g20'),    (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),  (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'), './images/cars/bmw/seria-3/g20/wagon/m-sport/bmw-seria-3-g20-wagon-m-sport-main.png', TRUE),

    -- BMW M3 G80 M Sport: sedan + wagon (wagon)
    ((SELECT generation_ID FROM generations WHERE generation_name = 'g80'),    (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),  (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'), './images/cars/bmw/m3/g80/sedan/m-sport/bmw-m3-g80-sedan-m-sport-main.png',         TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'g80'),    (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),  (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'), './images/cars/bmw/m3/g80/wagon/m-sport/bmw-m3-g80-wagon-m-sport-main.png',         TRUE),

    -- Pozostałe wpisy z Twojej listy (z zachowanym body_type_ID)
    ((SELECT generation_ID FROM generations WHERE generation_name = 'j'),           (SELECT trim_ID FROM trims WHERE trim_name = 'sport'           AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'opel')),       (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), './images/cars/opel/astra/j/hatchback/sport/opel-astra-j-hatchback-sport-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk8 vw'),      (SELECT trim_ID FROM trims WHERE trim_name = 'r line'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen')), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), './images/cars/volkswagen/golf/mk8-vw/hatchback/r-line/volkswagen-golf-mk8-vw-hatchback-r-line-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = '992'),         (SELECT trim_ID FROM trims WHERE trim_name = 'gt3'             AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'porsche')),    (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     './images/cars/porsche/911/992/coupe/gt3/porsche-911-992-coupe-gt3-main.png',     TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'stradale'),    (SELECT trim_ID FROM trims WHERE trim_name = 'assetto fiorano' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari')),    (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     './images/cars/ferrari/sf90/stradale/coupe/assetto-fiorano/ferrari-sf90-stradale-coupe-assetto-fiorano-main.png', TRUE),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'chiron gen1'), (SELECT trim_ID FROM trims WHERE trim_name = 'pur sport'       AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bugatti')),    (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     './images/cars/bugatti/chiron/chiron-gen1/coupe/pur-sport/bugatti-chiron-chiron-gen1-coupe-pur-sport-main.png', TRUE);

-- 9. SILNIKI
INSERT INTO engines (engine_name, capacity, power, torque, fuel_ID, engine_type_ID, mileage_city, mileage_route, mileage_average, engine_code, engine_description)
VALUES
    ('1.0 EcoBoost',        998,  125,  200, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r3'),  6.1,  4.5,  5.1, 'm1em',   '3-cylindrowe turbo'),
    ('2.0 TDCI',            1997, 150,  370, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'diesel'),  (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'),  6.5,  5.7,  6.0, 't7ce',   'Bez układu hybrydowego'),
    ('5.0 Coyote',          5038, 450,  529, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v8'), 17.5,  9.2, 12.4, 'y8va',   'Wolnossące V8'),
    ('35 TFSI',             1984, 150,  270, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'),  7.2,  5.7,  6.1, 'dlvb',   'Miękka hybryda'),
    ('4.0 TFSI RS',         3996, 600,  800, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v8'), 16.2,  9.1, 11.8, 'dwsc',   'Biturbo V8'),
    ('1.6 Twinport ECOTEC', 1598, 115,  155, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'),  8.0,  6.0,  7.0, 'b16xer', 'Wolnossące R4'),
    ('2.0 TDI',             1968, 150,  360, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'diesel'),  (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'),  5.8,  4.2,  4.8, 'dfga',   'Diesel EVO'),
    ('3.0 S58',             2993, 510,  650, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r6'), 13.4,  7.8,  9.9, 's58b30', 'Rzędowe 6-cylindrowe biturbo'),
    ('4.0 M178',            3982, 530,  670, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v8'), 15.8,  8.9, 11.4, 'm178',   'AMG V8 biturbo'),
    ('4.0 GT3',             3996, 510,  470, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v6'), 18.0,  9.8, 13.0, 'mdg',    'Wolnossący bokser'),
    ('1.6 GR Turbo',        1618, 261,  360, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r3'), 10.2,  6.9,  8.2, 'g16e',   'Rajdowy 3-cylindrowiec'),
    ('2.0 VTEC Turbo',      1996, 320,  400, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 10.9,  7.2,  8.6, 'k20c1',  'Type R'),
    ('3.8 VR38DETT',        3799, 570,  637, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v6'), 16.5,  9.5, 11.8, 'vr38',   'Ręcznie składane V6'),
    ('2.0 T-GDI N',         1998, 280,  392, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'), 11.0,  6.8,  8.3, 'g4kh',   'Sportowy kompakt'),
    ('2.0 B5',              1969, 250,  350, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'hybrid'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'r4'),  8.4,  6.1,  7.0, 'b420',   'Mild hybrid'),
    ('3.0 V6 PHEV',         2992, 830,  740, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'hybrid'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v6'),  7.5,  6.8,  6.4, 'f163',   'hybrid plug-in'),
    ('4.0 V8 PHEV',         3990, 1000, 800, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'hybrid'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v8'),  7.9,  7.0,  6.7, 'f154',   'Hypercar PHEV'),
    ('6.5 V12',             6498, 780,  720, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v12'),24.0, 12.1, 16.8, 'l539',   'Wolnossące V12'),
    ('8.0 W16',             7993, 1500, 1600,(SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'w16'),35.2, 15.1, 22.5, 'wr1',    'Quad-turbo W16'),
    ('8.3 V16 PHEV',        8350, 1800, 1900,(SELECT fuel_ID FROM fuels WHERE fuel_name = 'hybrid'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v12'),18.0, 10.5, 13.5, 'v16-01', 'Wolnossące V16 + EV'),
    ('4.0 M840T',           3994, 750,  800, (SELECT fuel_ID FROM fuels WHERE fuel_name = 'petrol'), (SELECT engine_type_ID FROM engine_types WHERE engine_configuration = 'v8'), 17.0,  9.4, 12.1, 'm840t',  'Twin-turbo V8');

-- 10. PRZYKŁADOWE KONFIGURACJE AUT (od cywilnych po hypercary)
INSERT INTO cars (generation_ID, engine_ID, body_type_ID, gearbox_ID, drivetrain_ID, drivetrain_description, trim_ID, zero_to_sixty, v_max, weight_kg, door_count, msrp_pln, car_description)
VALUES
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk8'),         (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost'),        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'), (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'st line'         AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),        9.9,  200, 1163, 5,  95000,  'Miejski Ford w pakiecie ST-Line.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk5'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI'),            (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'), (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'st line'         AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),       10.0,  208, 1620, 5,  120000, 'Rodzinne wagon.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 's550'),        (SELECT engine_ID FROM engines WHERE engine_name = '5.0 Coyote'),          (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),     (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'titanium'        AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),        4.3,  250, 1730, 2,  260000, 'Klasyczne V8.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'b9'),          (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 's tronic'),   (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 's line'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),        8.9,  225, 1460, 5,  160000, 'Audi A4 B9.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'c8 rs'),       (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS'),         (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),     (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'rs'              AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),        3.6,  305, 2075, 5,  690000, 'RS6 Avant.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'j'),           (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC'), (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f17'),        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'sport'           AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'opel')),       12.0,  193, 1400, 4,  80000,  'Astra J.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'mk8 vw'),      (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dsg dq250'),  (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'r line'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen')),  8.8, 223, 1390, 5,  145000, 'Golf 8.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'g20'),         (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),     (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'm sport'         AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),         3.9,  290, 1730, 4,  480000, 'BMW Serii 3 G20.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'c190'),        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 M178'),            (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'amg line'        AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes')),    3.6,  316, 1625, 2,  750000, 'Mercedes-AMG GT.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = '992'),         (SELECT engine_ID FROM engines WHERE engine_name = '4.0 GT3'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'pdk 8'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'gt3'             AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'porsche')),     3.4,  318, 1435, 2,  1050000,'Porsche 911 GT3.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'xp210'),       (SELECT engine_ID FROM engines WHERE engine_name = '1.6 GR Turbo'),        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'gr manual 6'),(SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'gr sport'        AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'toyota')),      5.5,  230, 1280, 3,  210000, 'GR Yaris.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'fk8'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 VTEC Turbo'),      (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'gr manual 6'),(SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'type r'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'honda')),       5.7,  272, 1380, 5,  230000, 'Civic Type R.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'r35'),         (SELECT engine_ID FROM engines WHERE engine_name = '3.8 VR38DETT'),        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'nismo'           AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'nissan')),      2.8,  330, 1725, 2,  950000, 'GT-R NISMO.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'pd'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 T-GDI N'),         (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'), (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'n line'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'hyundai')),     5.9,  250, 1405, 5,  165000, 'i30 N.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'nx'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dsg dq250'),  (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'rs'              AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'skoda')),       8.7,  225, 1480, 5,  175000, 'Octavia IV.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'r83'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),              (SELECT body_type_ID FROM body_types WHERE body_type_name = 'liftback'),  (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),     (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'gt'              AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'peugeot')),     7.3,  250, 1535, 5,  195000, '508 GT.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'spa'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),              (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),       (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),     (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'r design'        AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volvo')),       6.9,  180, 1920, 5,  265000, 'XC60.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'gtb gen1'),    (SELECT engine_ID FROM engines WHERE engine_name = '3.0 V6 PHEV'),         (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f1 dct 8'),   (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'assetto fiorano' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari')),     2.9,  330, 1470, 2,  1650000,'Ferrari 296 GTB.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'stradale'),    (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV'),         (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f1 dct 8'),   (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'assetto fiorano' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari')),     2.5,  340, 1570, 2,  2600000,'Ferrari SF90 Stradale.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'lp640'),       (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'lp'              AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini')), 2.9,  350, 1559, 2,  1800000,'Lamborghini V12.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'chiron gen1'), (SELECT engine_ID FROM engines WHERE engine_name = '8.0 W16'),             (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'pur sport'       AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bugatti')),     2.3,  350, 1945, 2,  14500000,'Bugatti Chiron Pur Sport.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = 'v16 gen1'),    (SELECT engine_ID FROM engines WHERE engine_name = '8.3 V16 PHEV'),        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f1 dct 8'),   (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'pur sport'       AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bugatti')),     2.0,  445, 1995, 2,  19000000,'Bugatti Tourbillon.'),
    ((SELECT generation_ID FROM generations WHERE generation_name = '750s gen1'),   (SELECT engine_ID FROM engines WHERE engine_name = '4.0 M840T'),           (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),     (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),      (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'), '', (SELECT trim_ID FROM trims WHERE trim_name = 'spider'          AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren')),     2.8,  332, 1327, 2,  1550000,'McLaren 750S.');

USE cozaszrotpl;

INSERT INTO cars (
    generation_ID,
    engine_ID,
    body_type_ID,
    gearbox_ID,
    drivetrain_ID,
    drivetrain_description,
    trim_ID,
    zero_to_sixty,
    v_max,
    weight_kg,
    door_count,
    msrp_pln,
    car_description
)
VALUES
    -- Ford (focus, ranger)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'focus' AND g.generation_name = 'mk4'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'st line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),
        10.2, 200, 1340, 5, 118000, 'Focus Mk4 ST Line.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'ranger' AND g.generation_name = 't6'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Dołączany napęd 4x4 z reduktorem.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'titanium' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ford')),
        10.6, 175, 2240, 4, 215000, 'Wszechstronny pickup.'
    ),

    -- Audi (a3, a6, q8)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'a3' AND g.generation_name = '8v'),
        (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 's tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 's line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),
        8.2, 224, 1345, 5, 135000, 'Kompakt klasy premium.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'a6' AND g.generation_name = 'c8'),
        (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 's tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 's line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),
        8.5, 240, 1775, 5, 285000, 'Biznesowe wagon C8.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'q8' AND g.generation_name = '4m'),
        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Stały napęd quattro.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'rs' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'audi')),
        3.8, 305, 2390, 5, 730000, 'Sportowy SUV coupe.'
    ),

    -- Opel (corsa)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'opel' AND m.model_name = 'corsa' AND g.generation_name = 'f'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f17'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'opel')),
        10.2, 195, 1165, 5, 89000, 'Zwinne auto miejskie.'
    ),

    -- Volkswagen (polo, passat)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volkswagen' AND m.model_name = 'polo' AND g.generation_name = 'aw'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dsg dq250'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'r line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen')),
        9.5, 200, 1185, 5, 105000, 'Polo w pakiecie R Line.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volkswagen' AND m.model_name = 'passat' AND g.generation_name = 'b8'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dsg dq250'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'r line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volkswagen')),
        8.9, 218, 1545, 5, 190000, 'Flotowy i rodzinny klasyk.'
    ),

    -- BMW (seria 5, m4)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bmw' AND m.model_name = 'seria 5' AND g.generation_name = 'g30'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),
        6.4, 250, 1715, 4, 275000, 'Limuzyna G30 w M Pakiecie.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bmw' AND m.model_name = 'm4' AND g.generation_name = 'g82'),
        (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),
        3.9, 290, 1780, 2, 540000, 'Sportowe coupe G82.'
    ),

    -- Mercedes (klasa c, klasa e)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mercedes' AND m.model_name = 'klasa c' AND g.generation_name = 'w205'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = '9g tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'amg line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes')),
        6.6, 246, 1595, 4, 220000, 'Klasa C W205 AMG Line.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mercedes' AND m.model_name = 'klasa e' AND g.generation_name = 'w213'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = '9g tronic'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'amg line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mercedes')),
        7.7, 235, 1845, 5, 310000, 'Komfortowe wagon klasy wyższej.'
    ),

    -- Porsche (cayenne, taycan)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'porsche' AND m.model_name = 'cayenne' AND g.generation_name = 'e3'),
        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'pdk 8'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        'Napęd na cztery koła Porsche.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gt3' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'porsche')),
        3.9, 286, 2220, 5, 680000, 'Mocny SUV E3.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'porsche' AND m.model_name = 'taycan' AND g.generation_name = 'j1'),
        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'pdk 8'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gt3' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'porsche')),
        2.8, 260, 2295, 4, 790000, 'Sportowy sedan J1.'
    ),

    -- Toyota (corolla, camry, supra)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'corolla' AND g.generation_name = 'e210'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'gr manual 6'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gr sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'toyota')),
        7.9, 210, 1445, 5, 148000, 'Corolla TS GR Sport.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'camry' AND g.generation_name = 'xv70'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gr sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'toyota')),
        8.3, 180, 1620, 4, 195000, 'Komfortowy sedan XV70.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'supra' AND g.generation_name = 'a90'),
        (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        'Mechanizm różnicowy o ograniczonym poślizgu.',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gr sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'toyota')),
        4.3, 250, 1525, 2, 330000, 'GR Supra A90.'
    ),

    -- Honda (accord)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'honda' AND m.model_name = 'accord' AND g.generation_name = 'cv'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 VTEC Turbo'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'type r' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'honda')),
        6.6, 225, 1530, 4, 185000, 'Accord CV.'
    ),

    -- Nissan (qashqai)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'nissan' AND m.model_name = 'qashqai' AND g.generation_name = 'j12'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'nismo' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'nissan')),
        9.5, 196, 1410, 5, 155000, 'Crossover J12.'
    ),

    -- Hyundai (ioniq 5)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'hyundai' AND m.model_name = 'ioniq 5' AND g.generation_name = 'ne'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'suv'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'n line' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'hyundai')),
        5.2, 185, 2100, 5, 240000, 'Ioniq 5 NE.'
    ),

    -- Skoda (superb)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'skoda' AND m.model_name = 'superb' AND g.generation_name = 'b8 skoda'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'liftback'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dsg dq250'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'rs' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'skoda')),
        8.6, 224, 1565, 5, 205000, 'Superb III liftback.'
    ),

    -- Peugeot (208)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'peugeot' AND m.model_name = '208' AND g.generation_name = 'p21'),
        (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'hatchback'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'powershift'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'fwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'gt' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'peugeot')),
        9.9, 198, 1165, 5, 102000, 'Peugeot 208 GT.'
    ),

    -- Volvo (v90)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volvo' AND m.model_name = 'v90' AND g.generation_name = 'spa v90'),
        (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'r design' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'volvo')),
        7.4, 180, 1965, 5, 295000, 'Duże wagon Volvo.'
    ),

    -- Ferrari (812)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ferrari' AND m.model_name = '812' AND g.generation_name = 'superfast'),
        (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f1 dct 8'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'assetto fiorano' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'ferrari')),
        2.9, 340, 1630, 2, 1950000, '812 Superfast V12.'
    ),

    -- Lamborghini (revuelto)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'lamborghini' AND m.model_name = 'revuelto' AND g.generation_name = 'lb744'),
        (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'f1 dct 8'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'lp' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'lamborghini')),
        2.5, 350, 1772, 2, 2850000, 'Revuelto HPEV.'
    ),

    -- McLaren (p1, artura)
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mclaren' AND m.model_name = 'p1' AND g.generation_name = 'p1 gen1'),
        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'spider' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren')),
        2.8, 350, 1490, 2, 8500000, 'McLaren P1.'
    ),
    (
        (SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mclaren' AND m.model_name = 'artura' AND g.generation_name = 'artura gen1'),
        (SELECT engine_ID FROM engines WHERE engine_name = '3.0 V6 PHEV'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'coupe'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'dct 7'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'rwd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'spider' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'mclaren')),
        3.0, 330, 1498, 2, 1320000, 'McLaren Artura.'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'g80'),
        (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'sedan'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),
        3.9, 250, 1780, 4, 430000, 'BMW M3 G80 Sedan w pakiecie M.'
    ),
    (
        (SELECT generation_ID FROM generations WHERE generation_name = 'g80'),
        (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58'),
        (SELECT body_type_ID FROM body_types WHERE body_type_name = 'wagon'),
        (SELECT gearbox_ID FROM gearboxes WHERE gearbox_name = 'zf 8hp'),
        (SELECT drivetrain_ID FROM drivetrains WHERE drivetrain_name = 'awd'),
        '',
        (SELECT trim_ID FROM trims WHERE trim_name = 'm sport' AND brand_ID = (SELECT brand_ID FROM brands WHERE brand_name = 'bmw')),
        3.7, 250, 1865, 5, 455000, 'BMW M3 G80 / G81 Touring w pakiecie M.'
    );

USE cozaszrotpl;

INSERT INTO generations_engines (generation_ID, engine_ID)
VALUES
    -- Ford (5)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'fiesta'  AND g.generation_name = 'mk8'),          (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'focus'   AND g.generation_name = 'mk4'),          (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'mondeo'  AND g.generation_name = 'mk5'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'mustang' AND g.generation_name = 's550'),         (SELECT engine_ID FROM engines WHERE engine_name = '5.0 Coyote')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ford' AND m.model_name = 'ranger'  AND g.generation_name = 't6'),           (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDCI')),

    -- Audi (5)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'a3'    AND g.generation_name = '8v'),           (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'a4'    AND g.generation_name = 'b9'),           (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'a6'    AND g.generation_name = 'c8'),           (SELECT engine_ID FROM engines WHERE engine_name = '35 TFSI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'rs6'   AND g.generation_name = 'c8 rs'),        (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'audi' AND m.model_name = 'q8'    AND g.generation_name = '4m'),           (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS')),

    -- Opel (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'opel' AND m.model_name = 'corsa' AND g.generation_name = 'f'),            (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'opel' AND m.model_name = 'astra' AND g.generation_name = 'j'),            (SELECT engine_ID FROM engines WHERE engine_name = '1.6 Twinport ECOTEC')),

    -- Volkswagen (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volkswagen' AND m.model_name = 'polo'   AND g.generation_name = 'aw'),     (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volkswagen' AND m.model_name = 'golf'   AND g.generation_name = 'mk8 vw'), (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volkswagen' AND m.model_name = 'passat' AND g.generation_name = 'b8'),     (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI')),

    -- BMW (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bmw' AND m.model_name = 'seria 3' AND g.generation_name = 'g20'),          (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bmw' AND m.model_name = 'seria 5' AND g.generation_name = 'g30'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bmw' AND m.model_name = 'm4'      AND g.generation_name = 'g82'),          (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58')),

    -- Mercedes (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mercedes' AND m.model_name = 'klasa c' AND g.generation_name = 'w205'),     (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mercedes' AND m.model_name = 'klasa e' AND g.generation_name = 'w213'),     (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mercedes' AND m.model_name = 'amg gt'  AND g.generation_name = 'c190'),     (SELECT engine_ID FROM engines WHERE engine_name = '4.0 M178')),

    -- Porsche (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'porsche' AND m.model_name = '911'     AND g.generation_name = '992'),          (SELECT engine_ID FROM engines WHERE engine_name = '4.0 GT3')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'porsche' AND m.model_name = 'cayenne' AND g.generation_name = 'e3'),           (SELECT engine_ID FROM engines WHERE engine_name = '4.0 TFSI RS')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'porsche' AND m.model_name = 'taycan'  AND g.generation_name = 'j1'),           (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV')),

    -- Toyota (4)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'yaris'   AND g.generation_name = 'xp210'),        (SELECT engine_ID FROM engines WHERE engine_name = '1.6 GR Turbo')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'corolla' AND g.generation_name = 'e210'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'camry'   AND g.generation_name = 'xv70'),         (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'toyota' AND m.model_name = 'supra'   AND g.generation_name = 'a90'),          (SELECT engine_ID FROM engines WHERE engine_name = '3.0 S58')),

    -- Honda (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'honda' AND m.model_name = 'civic'  AND g.generation_name = 'fk8'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 VTEC Turbo')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'honda' AND m.model_name = 'accord' AND g.generation_name = 'cv'),           (SELECT engine_ID FROM engines WHERE engine_name = '2.0 VTEC Turbo')),

    -- Nissan (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'nissan' AND m.model_name = 'qashqai' AND g.generation_name = 'j12'),         (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'nissan' AND m.model_name = 'gt r'    AND g.generation_name = 'r35'),         (SELECT engine_ID FROM engines WHERE engine_name = '3.8 VR38DETT')),

    -- Hyundai (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'hyundai' AND m.model_name = 'i30'     AND g.generation_name = 'pd'),           (SELECT engine_ID FROM engines WHERE engine_name = '2.0 T-GDI N')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'hyundai' AND m.model_name = 'ioniq 5' AND g.generation_name = 'ne'),           (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),

    -- Skoda (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'skoda' AND m.model_name = 'octavia' AND g.generation_name = 'nx'),           (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'skoda' AND m.model_name = 'superb'  AND g.generation_name = 'b8 skoda'),     (SELECT engine_ID FROM engines WHERE engine_name = '2.0 TDI')),

    -- Peugeot (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'peugeot' AND m.model_name = '208' AND g.generation_name = 'p21'),          (SELECT engine_ID FROM engines WHERE engine_name = '1.0 EcoBoost')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'peugeot' AND m.model_name = '508' AND g.generation_name = 'r83'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),

    -- Volvo (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volvo' AND m.model_name = 'xc60' AND g.generation_name = 'spa'),          (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'volvo' AND m.model_name = 'v90'  AND g.generation_name = 'spa v90'),      (SELECT engine_ID FROM engines WHERE engine_name = '2.0 B5')),

    -- Ferrari (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ferrari' AND m.model_name = '296 gtb' AND g.generation_name = 'gtb gen1'),     (SELECT engine_ID FROM engines WHERE engine_name = '3.0 V6 PHEV')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ferrari' AND m.model_name = 'sf90'    AND g.generation_name = 'stradale'),     (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'ferrari' AND m.model_name = '812'     AND g.generation_name = 'superfast'),    (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12')),

    -- Lamborghini (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'lamborghini' AND m.model_name = 'huracan'  AND g.generation_name = 'lp640'),        (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'lamborghini' AND m.model_name = 'revuelto' AND g.generation_name = 'lb744'),        (SELECT engine_ID FROM engines WHERE engine_name = '6.5 V12')),

    -- Bugatti (2)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bugatti' AND m.model_name = 'chiron'     AND g.generation_name = 'chiron gen1'),  (SELECT engine_ID FROM engines WHERE engine_name = '8.0 W16')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'bugatti' AND m.model_name = 'tourbillon' AND g.generation_name = 'v16 gen1'),     (SELECT engine_ID FROM engines WHERE engine_name = '8.3 V16 PHEV')),

    -- McLaren (3)
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mclaren' AND m.model_name = '750s'   AND g.generation_name = '750s gen1'),    (SELECT engine_ID FROM engines WHERE engine_name = '4.0 M840T')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mclaren' AND m.model_name = 'p1'     AND g.generation_name = 'p1 gen1'),      (SELECT engine_ID FROM engines WHERE engine_name = '4.0 V8 PHEV')),
    ((SELECT g.generation_ID FROM generations g JOIN models m ON m.model_ID = g.model_ID JOIN brands b ON b.brand_ID = m.brand_ID WHERE b.brand_name = 'mclaren' AND m.model_name = 'artura' AND g.generation_name = 'artura gen1'),  (SELECT engine_ID FROM engines WHERE engine_name = '3.0 V6 PHEV'));