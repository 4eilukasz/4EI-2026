set names utf8mb4;

insert into panstwa (nazwa_panstwa)
    values
        ('USA'),
        ('Niemcy');

insert into marki (nazwa_marki, id_panstwa)
    values
        ('Ford',
        (select id_panstwa from panstwa where nazwa_panstwa = 'USA')
        ),
        ('Audi',
        (select id_panstwa from panstwa where nazwa_panstwa = 'Niemcy') 
        );

insert into modele (nazwa_modelu, id_marki)
    values
        (
            'Mondeo',
            (select id_marki from marki where nazwa_marki = 'Ford')
        ),
        (
            'A4',
            (select id_marki from marki where nazwa_marki = 'Audi')
        );

insert into generacje (nazwa_generacji, id_modelu, rok_produkcji_od, rok_produkcji_do)
    values
        (
            'MK5',
            (select id_modelu from modele where nazwa_modelu = 'Mondeo'),
            2014,
            2022
        ),
        (
            'B9',
            (select id_modelu from modele where nazwa_modelu = 'A4'),
            2015,
            2024
        );
        
insert into paliwa (nazwa_paliwa)
    values
        ('Benzyna'),
        ('Diesel'),
        ('Plug-in Hybrid');

insert into rodzaje_silnikow (liczba_tlokow, ulozenie_tlokow, oznaczenie_silnika)
    values
        (
            3,
            'Rzędowe',
            'R3'
        ),
        (
            4,
            'Rzędowe',
            'R4'
        );

insert into silniki (nazwa_silnika, pojemnosc, moc, moment_obrotowy, id_paliwa, id_rodzaju_silnika, spalanie_miasto, spalanie_trasa, spalanie_srednie, oznaczenie_producenta)
    values
        (
            '1.0 EcoBoost',
            998,
            125,
            NULL, -- nie chce mi sie sprawdzac
            (select id_paliwa from paliwa where nazwa_paliwa = 'Benzyna'),
            (select id_rodzaju_silnika from rodzaje_silnikow where liczba_tlokow = 3 and oznaczenie_silnika = 'R3'),
            8,
            6.5,
            7,
            'M1CA/M1CB'
        ),
        (
            '2.0 TDCi',
            1997,
            150,
            350,
            (select id_paliwa from paliwa where nazwa_paliwa = 'Diesel'),
            (select id_rodzaju_silnika from rodzaje_silnikow where liczba_tlokow = 4 and oznaczenie_silnika = 'R4'),
            NULL,
            NULL,
            5,
            'T7CE'
        ),
        (
            '35 TFSI',
            1984,
            150,
            270,
            (select id_paliwa from paliwa where nazwa_paliwa = 'Benzyna'),
            (select id_rodzaju_silnika from rodzaje_silnikow where liczba_tlokow = 4 and oznaczenie_silnika = 'R4'),
            8.5,
            6,
            7,
            'DMSB'
        );

insert into generacje_silniki (id_generacji, id_silnika)
    values (
        (select id_generacji from generacje where nazwa_generacji = 'MK5'),
        (select id_silnika from silniki where nazwa_silnika = '1.0 EcoBoost')
    ),
    (
        (select id_generacji from generacje where nazwa_generacji = 'MK5'),
        (select id_silnika from silniki where nazwa_silnika = '2.0 TDCi')
    ),
    (
        (select id_generacji from generacje where nazwa_generacji = 'B9'),
        (select id_silnika from silniki where nazwa_silnika = '35 TFSI')
    );

insert into nadwozia (nazwa_nadwozia)
    values
        ('Kombi'),
        ('Sedan'),
        ('Liftback');

insert into przeznaczenia (nazwa_przeznaczenia)
    values
        ('Rodzinne'),
        ('Sportowe');

insert into rodzaje_skrzyn_biegow (nazwa_rodzaju_skrzyni_biegow)
    values
        ('Automatyczna'),
        ('Manualna');

insert into nazwy_skrzyn_biegow (id_rodzaju_skrzyni_biegow, nazwa_skrzyni_biegow)
    values
        (
            (select id_rodzaju_skrzyni_biegow from rodzaje_skrzyn_biegow where nazwa_rodzaju_skrzyni_biegow = 'Automatyczna'),
            '6-biegowy PowerShift'
        ),
        (
            (select id_rodzaju_skrzyni_biegow from rodzaje_skrzyn_biegow where nazwa_rodzaju_skrzyni_biegow = 'Automatyczna'),
            '7-biegowy S-tronic'
        );

insert into napedy (nazwa_napedu)
    values
        ('FWD'),
        ('RWD'),
        ('AWD'),
        ('Inteligentne AWD');

insert into wersje_wyposazenia (nazwa_wersji_wyposazenia)
    values
        ('Titanium'),
        ('ST-Line'),
        ('S-Line');

insert into samochody (id_generacji, id_silnika, id_nadwozia, id_przeznaczenia, id_nazwy_skrzyni_biegow, id_napedu, id_wersji_wyposazenia, ile_do_setki, predkosc_max)
    values
        (
            (select id_generacji from generacje where nazwa_generacji = 'MK5'),
            (select id_silnika from silniki where pojemnosc = 1997 and moc = 150),
            (select id_nadwozia from nadwozia where nazwa_nadwozia = 'Kombi'),
            (select id_przeznaczenia from przeznaczenia where nazwa_przeznaczenia = 'Rodzinne'),
            (select id_nazwy_skrzyni_biegow from nazwy_skrzyn_biegow where nazwa_skrzyni_biegow = '6-biegowy PowerShift'),
            (select id_napedu from napedy where nazwa_napedu = 'FWD'),
            (select id_wersji_wyposazenia from wersje_wyposazenia where nazwa_wersji_wyposazenia = 'Titanium'),
            9.4,
            210
        ),
        (
            (select id_generacji from generacje where nazwa_generacji = 'B9'),
            (select id_silnika from silniki where pojemnosc = 1984 and moc = 150),
            (select id_nadwozia from nadwozia where nazwa_nadwozia = 'Kombi'),
            (select id_przeznaczenia from przeznaczenia where nazwa_przeznaczenia = 'Rodzinne'),
            (select id_nazwy_skrzyni_biegow from nazwy_skrzyn_biegow where nazwa_skrzyni_biegow = '7-biegowy S-tronic'),
            (select id_napedu from napedy where nazwa_napedu = 'FWD'),
            (select id_wersji_wyposazenia from wersje_wyposazenia where nazwa_wersji_wyposazenia = 'S-Line'),
            9.2,
            210
        );