-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql:3306
-- Generation Time: Dec 16, 2026 at 08:19 PM
-- Wersja serwera: 8.4.13
-- Wersja PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Baza danych: `cozaszrotpl`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `generacje`
--

CREATE TABLE `generacje` (
  `id_generacji` int NOT NULL,
  `nazwa_generacji` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `id_modelu` int NOT NULL,
  `rok_produkcji_od` year DEFAULT NULL,
  `rok_produkcji_do` year DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `generacje`
--

INSERT INTO `generacje` (`id_generacji`, `nazwa_generacji`, `id_modelu`, `rok_produkcji_od`, `rok_produkcji_do`) VALUES
(1, 'MK5', 1, '2014', '2022'),
(2, 'B9', 2, '2015', '2024');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `generacje_silniki`
--

CREATE TABLE `generacje_silniki` (
  `id_generacji` int NOT NULL,
  `id_silnika` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `generacje_silniki`
--

INSERT INTO `generacje_silniki` (`id_generacji`, `id_silnika`) VALUES
(1, 1),
(1, 2),
(2, 3);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `loga_marki`
--

CREATE TABLE `loga_marki` (
  `id_loga` int NOT NULL,
  `id_marki` int NOT NULL,
  `sciezka_loga_marki` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `marki`
--

CREATE TABLE `marki` (
  `id_marki` int NOT NULL,
  `nazwa_marki` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `id_panstwa` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `marki`
--

INSERT INTO `marki` (`id_marki`, `nazwa_marki`, `id_panstwa`) VALUES
(1, 'Ford', 1),
(2, 'Audi', 2);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `modele`
--

CREATE TABLE `modele` (
  `id_modelu` int NOT NULL,
  `nazwa_modelu` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `id_marki` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `modele`
--

INSERT INTO `modele` (`id_modelu`, `nazwa_modelu`, `id_marki`) VALUES
(2, 'A4', 2),
(1, 'Mondeo', 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `nadwozia`
--

CREATE TABLE `nadwozia` (
  `id_nadwozia` int NOT NULL,
  `nazwa_nadwozia` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `nadwozia`
--

INSERT INTO `nadwozia` (`id_nadwozia`, `nazwa_nadwozia`) VALUES
(1, 'Kombi'),
(3, 'Liftback'),
(2, 'Sedan');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `napedy`
--

CREATE TABLE `napedy` (
  `id_napedu` int NOT NULL,
  `nazwa_napedu` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `napedy`
--

INSERT INTO `napedy` (`id_napedu`, `nazwa_napedu`) VALUES
(3, 'AWD'),
(1, 'FWD'),
(4, 'Inteligentne AWD'),
(2, 'RWD');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `nazwy_skrzyn_biegow`
--

CREATE TABLE `nazwy_skrzyn_biegow` (
  `id_nazwy_skrzyni_biegow` int NOT NULL,
  `id_rodzaju_skrzyni_biegow` int NOT NULL,
  `nazwa_skrzyni_biegow` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `nazwy_skrzyn_biegow`
--

INSERT INTO `nazwy_skrzyn_biegow` (`id_nazwy_skrzyni_biegow`, `id_rodzaju_skrzyni_biegow`, `nazwa_skrzyni_biegow`) VALUES
(1, 1, '6-biegowy PowerShift'),
(2, 1, '7-biegowy S-tronic');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `paliwa`
--

CREATE TABLE `paliwa` (
  `id_paliwa` int NOT NULL,
  `nazwa_paliwa` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `paliwa`
--

INSERT INTO `paliwa` (`id_paliwa`, `nazwa_paliwa`) VALUES
(1, 'Benzyna'),
(2, 'Diesel'),
(3, 'Plug-in Hybrid');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `panstwa`
--

CREATE TABLE `panstwa` (
  `id_panstwa` int NOT NULL,
  `nazwa_panstwa` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `sciezka_flagi_panstwa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `panstwa`
--

INSERT INTO `panstwa` (`id_panstwa`, `nazwa_panstwa`, `sciezka_flagi_panstwa`) VALUES
(1, 'USA', NULL),
(2, 'Niemcy', NULL);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `przeznaczenia`
--

CREATE TABLE `przeznaczenia` (
  `id_przeznaczenia` int NOT NULL,
  `nazwa_przeznaczenia` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `przeznaczenia`
--

INSERT INTO `przeznaczenia` (`id_przeznaczenia`, `nazwa_przeznaczenia`) VALUES
(1, 'Rodzinne'),
(2, 'Sportowe');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `rodzaje_silnikow`
--

CREATE TABLE `rodzaje_silnikow` (
  `id_rodzaju_silnika` int NOT NULL,
  `liczba_tlokow` int DEFAULT NULL,
  `ulozenie_tlokow` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `oznaczenie_silnika` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `rodzaje_silnikow`
--

INSERT INTO `rodzaje_silnikow` (`id_rodzaju_silnika`, `liczba_tlokow`, `ulozenie_tlokow`, `oznaczenie_silnika`) VALUES
(1, 3, 'Rzędowe', 'R3'),
(2, 4, 'Rzędowe', 'R4');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `rodzaje_skrzyn_biegow`
--

CREATE TABLE `rodzaje_skrzyn_biegow` (
  `id_rodzaju_skrzyni_biegow` int NOT NULL,
  `nazwa_rodzaju_skrzyni_biegow` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `rodzaje_skrzyn_biegow`
--

INSERT INTO `rodzaje_skrzyn_biegow` (`id_rodzaju_skrzyni_biegow`, `nazwa_rodzaju_skrzyni_biegow`) VALUES
(1, 'Automatyczna'),
(2, 'Manualna');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `samochody`
--

CREATE TABLE `samochody` (
  `id_samochodu` int NOT NULL,
  `id_generacji` int NOT NULL,
  `id_silnika` int NOT NULL,
  `id_nadwozia` int NOT NULL,
  `id_przeznaczenia` int DEFAULT NULL,
  `id_nazwy_skrzyni_biegow` int NOT NULL,
  `id_napedu` int NOT NULL,
  `id_wersji_wyposazenia` int DEFAULT NULL,
  `ile_do_setki` decimal(4,1) DEFAULT NULL,
  `predkosc_max` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `samochody`
--

INSERT INTO `samochody` (`id_samochodu`, `id_generacji`, `id_silnika`, `id_nadwozia`, `id_przeznaczenia`, `id_nazwy_skrzyni_biegow`, `id_napedu`, `id_wersji_wyposazenia`, `ile_do_setki`, `predkosc_max`) VALUES
(1, 1, 2, 1, 1, 1, 1, 1, 9.4, 210),
(2, 2, 3, 1, 1, 2, 1, 3, 9.2, 210);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `silniki`
--

CREATE TABLE `silniki` (
  `id_silnika` int NOT NULL,
  `nazwa_silnika` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pojemnosc` int DEFAULT NULL,
  `moc` int DEFAULT NULL,
  `moment_obrotowy` int DEFAULT NULL,
  `id_paliwa` int DEFAULT NULL,
  `id_rodzaju_silnika` int DEFAULT NULL,
  `spalanie_miasto` decimal(5,2) DEFAULT NULL,
  `spalanie_trasa` decimal(5,2) DEFAULT NULL,
  `spalanie_srednie` decimal(5,2) DEFAULT NULL,
  `oznaczenie_producenta` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `silniki`
--

INSERT INTO `silniki` (`id_silnika`, `nazwa_silnika`, `pojemnosc`, `moc`, `moment_obrotowy`, `id_paliwa`, `id_rodzaju_silnika`, `spalanie_miasto`, `spalanie_trasa`, `spalanie_srednie`, `oznaczenie_producenta`) VALUES
(1, '1.0 EcoBoost', 998, 125, NULL, 1, 1, 8.00, 6.50, 7.00, 'M1CA/M1CB'),
(2, '2.0 TDCi', 1997, 150, 350, 2, 2, NULL, NULL, 5.00, 'T7CE'),
(3, '35 TFSI', 1984, 150, 270, 1, 2, 8.50, 6.00, 7.00, 'DMSB');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`) VALUES
(1, 'admin', '$2y$10$rApC3lG74sVgvJT6glah1OmSn3tTjIna99yKK90bPa6vJSprkIX1u', 'admin@admin.pl'); -- admin admin

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `wersje_wyposazenia`
--

CREATE TABLE `wersje_wyposazenia` (
  `id_wersji_wyposazenia` int NOT NULL,
  `nazwa_wersji_wyposazenia` varchar(45) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Zrzut danych tabeli `wersje_wyposazenia`
--

INSERT INTO `wersje_wyposazenia` (`id_wersji_wyposazenia`, `nazwa_wersji_wyposazenia`) VALUES
(3, 'S-Line'),
(2, 'ST-Line'),
(1, 'Titanium');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `zdjecia_generacji`
--

CREATE TABLE `zdjecia_generacji` (
  `id_zdjecia` int NOT NULL,
  `id_generacji` int NOT NULL,
  `sciezka_zdjecia_generacji` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `czy_glowne` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `generacje`
--
ALTER TABLE `generacje`
  ADD PRIMARY KEY (`id_generacji`),
  ADD UNIQUE KEY `id_generacji` (`id_generacji`),
  ADD UNIQUE KEY `nazwa_generacji` (`nazwa_generacji`,`id_modelu`),
  ADD KEY `id_modelu` (`id_modelu`);

--
-- Indeksy dla tabeli `generacje_silniki`
--
ALTER TABLE `generacje_silniki`
  ADD UNIQUE KEY `id_silnika` (`id_silnika`,`id_generacji`),
  ADD KEY `id_generacji` (`id_generacji`);

--
-- Indeksy dla tabeli `loga_marki`
--
ALTER TABLE `loga_marki`
  ADD PRIMARY KEY (`id_loga`),
  ADD UNIQUE KEY `id_loga` (`id_loga`),
  ADD KEY `id_marki` (`id_marki`);

--
-- Indeksy dla tabeli `marki`
--
ALTER TABLE `marki`
  ADD PRIMARY KEY (`id_marki`),
  ADD UNIQUE KEY `id_marki` (`id_marki`),
  ADD UNIQUE KEY `nazwa_marki` (`nazwa_marki`),
  ADD KEY `id_panstwa` (`id_panstwa`);

--
-- Indeksy dla tabeli `modele`
--
ALTER TABLE `modele`
  ADD PRIMARY KEY (`id_modelu`),
  ADD UNIQUE KEY `id_modelu` (`id_modelu`),
  ADD UNIQUE KEY `nazwa_modelu` (`nazwa_modelu`,`id_marki`),
  ADD KEY `id_marki` (`id_marki`);

--
-- Indeksy dla tabeli `nadwozia`
--
ALTER TABLE `nadwozia`
  ADD PRIMARY KEY (`id_nadwozia`),
  ADD UNIQUE KEY `id_nadwozia` (`id_nadwozia`),
  ADD UNIQUE KEY `nazwa_nadwozia` (`nazwa_nadwozia`);

--
-- Indeksy dla tabeli `napedy`
--
ALTER TABLE `napedy`
  ADD PRIMARY KEY (`id_napedu`),
  ADD UNIQUE KEY `id_napedu` (`id_napedu`),
  ADD UNIQUE KEY `nazwa_napedu` (`nazwa_napedu`);

--
-- Indeksy dla tabeli `nazwy_skrzyn_biegow`
--
ALTER TABLE `nazwy_skrzyn_biegow`
  ADD PRIMARY KEY (`id_nazwy_skrzyni_biegow`),
  ADD UNIQUE KEY `id_nazwy_skrzyni_biegow` (`id_nazwy_skrzyni_biegow`),
  ADD UNIQUE KEY `nazwa_skrzyni_biegow` (`nazwa_skrzyni_biegow`),
  ADD KEY `id_rodzaju_skrzyni_biegow` (`id_rodzaju_skrzyni_biegow`);

--
-- Indeksy dla tabeli `paliwa`
--
ALTER TABLE `paliwa`
  ADD PRIMARY KEY (`id_paliwa`),
  ADD UNIQUE KEY `id_paliwa` (`id_paliwa`),
  ADD UNIQUE KEY `nazwa_paliwa` (`nazwa_paliwa`);

--
-- Indeksy dla tabeli `panstwa`
--
ALTER TABLE `panstwa`
  ADD PRIMARY KEY (`id_panstwa`),
  ADD UNIQUE KEY `id_panstwa` (`id_panstwa`),
  ADD UNIQUE KEY `nazwa_panstwa` (`nazwa_panstwa`);

--
-- Indeksy dla tabeli `przeznaczenia`
--
ALTER TABLE `przeznaczenia`
  ADD PRIMARY KEY (`id_przeznaczenia`),
  ADD UNIQUE KEY `id_przeznaczenia` (`id_przeznaczenia`),
  ADD UNIQUE KEY `nazwa_przeznaczenia` (`nazwa_przeznaczenia`);

--
-- Indeksy dla tabeli `rodzaje_silnikow`
--
ALTER TABLE `rodzaje_silnikow`
  ADD PRIMARY KEY (`id_rodzaju_silnika`),
  ADD UNIQUE KEY `id_rodzaju_silnika` (`id_rodzaju_silnika`),
  ADD UNIQUE KEY `oznaczenie_silnika` (`oznaczenie_silnika`),
  ADD UNIQUE KEY `liczba_tlokow` (`liczba_tlokow`,`ulozenie_tlokow`);

--
-- Indeksy dla tabeli `rodzaje_skrzyn_biegow`
--
ALTER TABLE `rodzaje_skrzyn_biegow`
  ADD PRIMARY KEY (`id_rodzaju_skrzyni_biegow`),
  ADD UNIQUE KEY `id_rodzaju_skrzyni_biegow` (`id_rodzaju_skrzyni_biegow`),
  ADD UNIQUE KEY `nazwa_rodzaju_skrzyni_biegow` (`nazwa_rodzaju_skrzyni_biegow`);

--
-- Indeksy dla tabeli `samochody`
--
ALTER TABLE `samochody`
  ADD PRIMARY KEY (`id_samochodu`),
  ADD UNIQUE KEY `id_samochodu` (`id_samochodu`),
  ADD UNIQUE KEY `id_generacji` (`id_generacji`,`id_silnika`,`id_nadwozia`,`id_przeznaczenia`,`id_nazwy_skrzyni_biegow`,`id_napedu`,`id_wersji_wyposazenia`),
  ADD KEY `id_silnika` (`id_silnika`),
  ADD KEY `id_nadwozia` (`id_nadwozia`),
  ADD KEY `id_przeznaczenia` (`id_przeznaczenia`),
  ADD KEY `id_nazwy_skrzyni_biegow` (`id_nazwy_skrzyni_biegow`),
  ADD KEY `id_napedu` (`id_napedu`),
  ADD KEY `id_wersji_wyposazenia` (`id_wersji_wyposazenia`);

--
-- Indeksy dla tabeli `silniki`
--
ALTER TABLE `silniki`
  ADD PRIMARY KEY (`id_silnika`),
  ADD UNIQUE KEY `id_silnika` (`id_silnika`),
  ADD UNIQUE KEY `oznaczenie_producenta` (`oznaczenie_producenta`),
  ADD KEY `id_paliwa` (`id_paliwa`),
  ADD KEY `id_rodzaju_silnika` (`id_rodzaju_silnika`);

--
-- Indeksy dla tabeli `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indeksy dla tabeli `wersje_wyposazenia`
--
ALTER TABLE `wersje_wyposazenia`
  ADD PRIMARY KEY (`id_wersji_wyposazenia`),
  ADD UNIQUE KEY `id_wersji_wyposazenia` (`id_wersji_wyposazenia`),
  ADD UNIQUE KEY `nazwa_wersji_wyposazenia` (`nazwa_wersji_wyposazenia`);

--
-- Indeksy dla tabeli `zdjecia_generacji`
--
ALTER TABLE `zdjecia_generacji`
  ADD PRIMARY KEY (`id_zdjecia`),
  ADD UNIQUE KEY `id_zdjecia` (`id_zdjecia`),
  ADD KEY `id_generacji` (`id_generacji`);

--
-- AUTO_INCREMENT dla zrzuconych tabel
--

--
-- AUTO_INCREMENT dla tabeli `generacje`
--
ALTER TABLE `generacje`
  MODIFY `id_generacji` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `loga_marki`
--
ALTER TABLE `loga_marki`
  MODIFY `id_loga` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT dla tabeli `marki`
--
ALTER TABLE `marki`
  MODIFY `id_marki` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `modele`
--
ALTER TABLE `modele`
  MODIFY `id_modelu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `nadwozia`
--
ALTER TABLE `nadwozia`
  MODIFY `id_nadwozia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT dla tabeli `napedy`
--
ALTER TABLE `napedy`
  MODIFY `id_napedu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT dla tabeli `nazwy_skrzyn_biegow`
--
ALTER TABLE `nazwy_skrzyn_biegow`
  MODIFY `id_nazwy_skrzyni_biegow` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `paliwa`
--
ALTER TABLE `paliwa`
  MODIFY `id_paliwa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT dla tabeli `panstwa`
--
ALTER TABLE `panstwa`
  MODIFY `id_panstwa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `przeznaczenia`
--
ALTER TABLE `przeznaczenia`
  MODIFY `id_przeznaczenia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `rodzaje_silnikow`
--
ALTER TABLE `rodzaje_silnikow`
  MODIFY `id_rodzaju_silnika` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `rodzaje_skrzyn_biegow`
--
ALTER TABLE `rodzaje_skrzyn_biegow`
  MODIFY `id_rodzaju_skrzyni_biegow` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `samochody`
--
ALTER TABLE `samochody`
  MODIFY `id_samochodu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT dla tabeli `silniki`
--
ALTER TABLE `silniki`
  MODIFY `id_silnika` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT dla tabeli `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT dla tabeli `wersje_wyposazenia`
--
ALTER TABLE `wersje_wyposazenia`
  MODIFY `id_wersji_wyposazenia` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT dla tabeli `zdjecia_generacji`
--
ALTER TABLE `zdjecia_generacji`
  MODIFY `id_zdjecia` int NOT NULL AUTO_INCREMENT;

--
-- Ograniczenia dla zrzutów tabel
--

--
-- Ograniczenia dla tabeli `generacje`
--
ALTER TABLE `generacje`
  ADD CONSTRAINT `generacje_ibfk_1` FOREIGN KEY (`id_modelu`) REFERENCES `modele` (`id_modelu`);

--
-- Ograniczenia dla tabeli `generacje_silniki`
--
ALTER TABLE `generacje_silniki`
  ADD CONSTRAINT `generacje_silniki_ibfk_1` FOREIGN KEY (`id_generacji`) REFERENCES `generacje` (`id_generacji`),
  ADD CONSTRAINT `generacje_silniki_ibfk_2` FOREIGN KEY (`id_silnika`) REFERENCES `silniki` (`id_silnika`);

--
-- Ograniczenia dla tabeli `loga_marki`
--
ALTER TABLE `loga_marki`
  ADD CONSTRAINT `loga_marki_ibfk_1` FOREIGN KEY (`id_marki`) REFERENCES `marki` (`id_marki`);

--
-- Ograniczenia dla tabeli `marki`
--
ALTER TABLE `marki`
  ADD CONSTRAINT `marki_ibfk_1` FOREIGN KEY (`id_panstwa`) REFERENCES `panstwa` (`id_panstwa`);

--
-- Ograniczenia dla tabeli `modele`
--
ALTER TABLE `modele`
  ADD CONSTRAINT `modele_ibfk_1` FOREIGN KEY (`id_marki`) REFERENCES `marki` (`id_marki`);

--
-- Ograniczenia dla tabeli `nazwy_skrzyn_biegow`
--
ALTER TABLE `nazwy_skrzyn_biegow`
  ADD CONSTRAINT `nazwy_skrzyn_biegow_ibfk_1` FOREIGN KEY (`id_rodzaju_skrzyni_biegow`) REFERENCES `rodzaje_skrzyn_biegow` (`id_rodzaju_skrzyni_biegow`);

--
-- Ograniczenia dla tabeli `samochody`
--
ALTER TABLE `samochody`
  ADD CONSTRAINT `samochody_ibfk_1` FOREIGN KEY (`id_generacji`) REFERENCES `generacje` (`id_generacji`),
  ADD CONSTRAINT `samochody_ibfk_2` FOREIGN KEY (`id_silnika`) REFERENCES `silniki` (`id_silnika`),
  ADD CONSTRAINT `samochody_ibfk_3` FOREIGN KEY (`id_nadwozia`) REFERENCES `nadwozia` (`id_nadwozia`),
  ADD CONSTRAINT `samochody_ibfk_4` FOREIGN KEY (`id_przeznaczenia`) REFERENCES `przeznaczenia` (`id_przeznaczenia`),
  ADD CONSTRAINT `samochody_ibfk_5` FOREIGN KEY (`id_nazwy_skrzyni_biegow`) REFERENCES `nazwy_skrzyn_biegow` (`id_nazwy_skrzyni_biegow`),
  ADD CONSTRAINT `samochody_ibfk_6` FOREIGN KEY (`id_napedu`) REFERENCES `napedy` (`id_napedu`),
  ADD CONSTRAINT `samochody_ibfk_7` FOREIGN KEY (`id_wersji_wyposazenia`) REFERENCES `wersje_wyposazenia` (`id_wersji_wyposazenia`);

--
-- Ograniczenia dla tabeli `silniki`
--
ALTER TABLE `silniki`
  ADD CONSTRAINT `silniki_ibfk_1` FOREIGN KEY (`id_paliwa`) REFERENCES `paliwa` (`id_paliwa`),
  ADD CONSTRAINT `silniki_ibfk_2` FOREIGN KEY (`id_rodzaju_silnika`) REFERENCES `rodzaje_silnikow` (`id_rodzaju_silnika`);

--
-- Ograniczenia dla tabeli `zdjecia_generacji`
--
ALTER TABLE `zdjecia_generacji`
  ADD CONSTRAINT `zdjecia_generacji_ibfk_1` FOREIGN KEY (`id_generacji`) REFERENCES `generacje` (`id_generacji`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
