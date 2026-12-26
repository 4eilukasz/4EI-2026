use cozaszrotpl;

SET foreign_key_checks = 0;

DROP TABLE IF EXISTS car_facts;
DROP TABLE IF EXISTS car_articles;
DROP TABLE IF EXISTS cars;
DROP TABLE IF EXISTS drivetrains;
DROP TABLE IF EXISTS gearboxes;
DROP TABLE IF EXISTS gearbox_types;
DROP TABLE IF EXISTS brand_logos;
DROP TABLE IF EXISTS generations_engines;
DROP TABLE IF EXISTS engines;
DROP TABLE IF EXISTS engine_types;
DROP TABLE IF EXISTS fuels;
DROP TABLE IF EXISTS generation_photos;
DROP TABLE IF EXISTS body_types;
DROP TABLE IF EXISTS generations;
DROP TABLE IF EXISTS models;
DROP TABLE IF EXISTS trims;
DROP TABLE IF EXISTS brands;
DROP TABLE IF EXISTS countries;

SET foreign_key_checks = 1;

use cozaszrotpl;

create table countries (
    country_ID int auto_increment unique PRIMARY KEY,
    country_name varchar(100) unique not null,
    country_flag_path varchar(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table brands (
    brand_ID int auto_increment unique PRIMARY KEY,
    brand_name varchar(45) unique not null, -- blokuje przed wpisaniem tej samej marki 2 razy
    country_ID int,
        FOREIGN KEY (country_ID) references countries(country_ID)
            on delete restrict on update cascade,
    brand_description text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- ALTER DATABASE cozaszrot CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

create table models (
    model_ID int auto_increment unique PRIMARY KEY,
    model_name varchar(45) not null,
    brand_ID int not null,
        FOREIGN KEY (brand_ID) references brands(brand_ID)
            on delete restrict on update cascade,
    model_description text,
    unique (model_name, brand_ID) -- blokuje przed wpisaniem tego samego modelu do tej samej marki
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;                                  -- przy wyrzuceniu bledu z duplikatem mozna uzyc try ... catch (kod bledu 1062)

create table generations (
    generation_ID int auto_increment unique PRIMARY KEY,
    generation_name varchar(45) not null,
    model_ID int not null,
        FOREIGN KEY (model_ID) references models(model_ID)
            on delete restrict on update cascade,
    production_year_from year,
    production_year_to year,
    generation_description text,
    unique (generation_name, model_ID) -- zeby nie bylo dwoch tych samych generacji w obrebie jednego modelu
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table trims (    -- wersje wyposazenia
    trim_ID int auto_increment unique PRIMARY KEY,
    brand_ID int not null,
        FOREIGN KEY (brand_ID) references brands(brand_ID)
            on delete restrict on update cascade,
    trim_name varchar(45) not null
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table body_types (    -- nadwozia
    body_type_ID int auto_increment unique PRIMARY KEY,
    body_type_name varchar(45) unique not null
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table generation_photos (
    photo_ID int auto_increment unique PRIMARY KEY,
    generation_ID int not null,
        FOREIGN KEY (generation_ID) references generations(generation_ID)
            on delete restrict on update cascade,
    trim_ID int,
        FOREIGN KEY (trim_ID) references trims(trim_ID)
            on delete set null on update cascade,
    body_type_ID int,
        FOREIGN KEY (body_type_ID) references body_types(body_type_ID)
            on delete set null on update cascade,
    generation_photo_path varchar(255),
    is_main boolean
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table fuels (
    fuel_ID int auto_increment unique PRIMARY KEY,
    fuel_name varchar(45) unique not null
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table engine_types (
    engine_type_ID int auto_increment unique not null PRIMARY KEY,
    piston_count int,
    piston_layout varchar(45),
    engine_configuration varchar(45) unique, -- V8, V6, W12
    unique (piston_count, piston_layout)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table engines (
    engine_ID int auto_increment unique PRIMARY KEY,
    engine_name varchar(45),
    capacity int,
    power int,
    torque int,
    fuel_ID int,
        FOREIGN KEY (fuel_ID) references fuels(fuel_ID)
            on delete restrict on update cascade,
    engine_type_ID int,
        FOREIGN KEY (engine_type_ID) references engine_types(engine_type_ID)
            on delete restrict on update cascade,
    mileage_city decimal(5, 2),
    mileage_route decimal(5, 2),
    mileage_average decimal(5, 2),
    engine_code varchar(45), -- Oznaczenie producenta
    engine_description text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table generations_engines (
    generation_ID int not null,
        FOREIGN KEY (generation_ID) references generations(generation_ID)
            on delete cascade on update cascade,
    engine_ID int not null,
        FOREIGN KEY (engine_ID) references engines(engine_ID)
            on delete cascade on update cascade,
    unique (engine_ID, generation_ID) -- blokuje przed wpisaniem tego samego silnika do generacji 2 razy
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table brand_logos (
    logo_ID int auto_increment unique PRIMARY KEY,
    brand_ID int not null,
        FOREIGN KEY (brand_ID) references brands(brand_ID)
            on delete restrict on update cascade,
    brand_logo_path varchar(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- create table purposes ( -- przeznaczenia
--     purpose_ID int auto_increment unique PRIMARY KEY,
--     purpose_name varchar(45) unique not null -- sportowe, rodzinne
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table gearbox_types ( -- rodzaje skrzyn biegow
    gearbox_type_ID int auto_increment unique PRIMARY KEY,
    gearbox_type_name varchar(45) unique not null
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- create table gearbox_names ( -- nazwy skrzyni biegow
--     gearbox_name_ID int auto_increment unique PRIMARY KEY,
--     gearbox_type_ID int not null,
--         FOREIGN KEY (gearbox_type_ID) references gearbox_types(gearbox_type_ID)
--             on delete restrict on update cascade,
--     gearbox_name varchar(100) unique,
--     gear_count int not null
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table gearboxes (
    gearbox_ID int auto_increment unique PRIMARY KEY,
    gearbox_type_ID int not null,
        FOREIGN KEY (gearbox_type_ID) references gearbox_types(gearbox_type_ID)
            on delete restrict on update cascade,
    gearbox_name varchar(100),  -- s tronic, g tronic
    gear_count int not null,
    gearbox_description text,
    unique(gearbox_type_ID, gearbox_name, gear_count)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table drivetrains (  -- napęd
    drivetrain_ID int auto_increment unique PRIMARY KEY,
    drivetrain_name varchar(45) unique not null
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table cars (
    car_ID int auto_increment unique PRIMARY KEY,
    generation_ID int not null,
        FOREIGN KEY (generation_ID) references generations(generation_ID)
            on delete restrict on update cascade,
    engine_ID int not null,
        FOREIGN KEY (engine_ID) references engines(engine_ID)
            on delete restrict on update cascade,
    body_type_ID int not null,
        FOREIGN KEY (body_type_ID) references body_types(body_type_ID)
            on delete restrict on update cascade,
    -- purpose_ID int,
    --     FOREIGN KEY (purpose_ID) references purposes(purpose_ID)
    --         on delete restrict on update cascade,
    gearbox_ID int not null,
        FOREIGN KEY (gearbox_ID) references gearboxes(gearbox_ID)
            on delete restrict on update cascade,
    drivetrain_ID int not null,
        FOREIGN KEY (drivetrain_ID) references drivetrains(drivetrain_ID)
            on delete restrict on update cascade,
    drivetrain_description text,
    trim_ID int,
        FOREIGN KEY (trim_ID) references trims(trim_ID)
            on delete restrict on update cascade,
    zero_to_sixty decimal(4, 1),
    v_max decimal(5, 1),
    weight_kg decimal(6, 2),
    door_count int,
    msrp_usd decimal(10, 2),
    msrp_eur decimal(10, 2),
    msrp_pln decimal(10, 2),
    car_description text,
    UNIQUE (generation_ID, engine_ID, body_type_ID, gearbox_ID, drivetrain_ID, trim_ID) -- purpose_ID -- unikalna konfiguracja
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table car_facts (
    car_fact_ID int auto_increment unique PRIMARY KEY,
    car_ID int not null,
        FOREIGN KEY (car_ID) references cars(car_ID)
            on delete restrict on update cascade,
    car_fact_title text,
    car_fact_text text,
    car_fact_order int default 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

create table car_articles (
    car_article_ID int auto_increment unique PRIMARY KEY,
    car_ID int not null,
        FOREIGN KEY (car_ID) references cars(car_ID)
            on delete restrict on update cascade,
    car_article_text text,
    car_article_updated_at date
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;