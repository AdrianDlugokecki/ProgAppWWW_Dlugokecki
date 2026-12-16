-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 16, 2026 at 10:28 AM
-- Wersja serwera: 10.4.28-MariaDB
-- Wersja PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moja_strona`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `page_list`
--

CREATE TABLE `page_list` (
  `id` int(10) UNSIGNED NOT NULL,
  `alias` varchar(20) NOT NULL,
  `page_title` varchar(255) NOT NULL,
  `page_content` text NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_list`
--

INSERT INTO `page_list` (`id`, `alias`, `page_title`, `page_content`, `status`) VALUES
(1, 'glowna', 'Strona główna', '<section class=\"clock-panel\" aria-label=\"Zegar i data\">\r\n    <p id=\"clock-display\" class=\"clock-text\">Ładowanie daty i czasu...</p>\r\n    <div class=\"clock-controls\">\r\n        <button type=\"button\" id=\"clock-start\">Start zegara</button>\r\n        <button type=\"button\" id=\"clock-stop\">Stop zegara</button>\r\n    </div>\r\n</section>\r\n\r\n<h1>Katalog produktów</h1>\r\n\r\n<section class=\"search-panel\" aria-label=\"Wyszukiwarka produktów\">\r\n    <div class=\"form-group\">\r\n        <label for=\"search-input\">Szukaj produktu po nazwie:</label>\r\n        <input type=\"search\" id=\"search-input\" placeholder=\"np. Klawiatura, Mysz...\">\r\n    </div>\r\n    <div aria-live=\"polite\" class=\"search-status\">\r\n        <p id=\"search-count\">Wyświetlane produkty: 3 z 3</p>\r\n        <p id=\"no-results\" hidden>Brak produktów spełniających kryteria wyszukiwania.</p>\r\n    </div>\r\n</section>\r\n\r\n<div class=\"products-grid\" id=\"products-grid\">\r\n    <article class=\"product-card\">\r\n        <h2>Klawiatura Mechaniczna</h2>\r\n        <img src=\"img/produkt1.jpg\" alt=\"Zdjęcie produktu 1\" width=\"600\" height=\"400\">\r\n        <p>Klawiatura mechaniczna o kompaktowym układzie z wielokolorowym podświetleniem.</p>\r\n        <p>299 PLN</p>\r\n        <a href=\"index.php?idp=produkt\">Dowiedz się więcej</a>\r\n    </article>\r\n\r\n    <article class=\"product-card\">\r\n        <h2>Mysz Bezprzewodowa</h2>\r\n        <img src=\"img/produkt2.jpg\" alt=\"Zdjęcie produktu 2\" width=\"600\" height=\"400\">\r\n        <p>Ergonomiczna mysz bezprzewodowa z precyzyjnym czujnikiem optycznym.</p>\r\n        <p>159 PLN</p>\r\n    </article>\r\n\r\n    <article class=\"product-card\">\r\n        <h2>Słuchawki nauszne</h2>\r\n        <img src=\"img/produkt3.jpg\" alt=\"Zdjęcie produktu 3\" width=\"600\" height=\"400\">\r\n        <p>Słuchawki nauszne z systemem aktywnej redukcji szumów.</p>\r\n        <p>249 PLN</p>\r\n    </article>\r\n</div>\r\n\r\n<section id=\"lab3-demo\" class=\"lab3-section\" aria-label=\"Demonstracja jQuery i AJAX\">\r\n    <h2>Demonstracja animacji jQuery i komunikacji AJAX</h2>\r\n\r\n    <div class=\"anim-stage\">\r\n        <button type=\"button\" id=\"anim-a\" class=\"anim-box\" aria-pressed=\"false\">\r\n            Animacja A (Kliknij)\r\n        </button>\r\n        <button type=\"button\" id=\"anim-b\" class=\"anim-box\">\r\n            Animacja B (Najedź / Fokus)\r\n        </button>\r\n        <button type=\"button\" id=\"anim-c\" class=\"anim-box\">\r\n            Animacja C (Krok +1)\r\n        </button>\r\n    </div>\r\n\r\n    <div class=\"lab3-controls\">\r\n        <p id=\"anim-c-status\" role=\"status\">Kroki animacji C: 0 / 5 (160 × 90 px)</p>\r\n        <button type=\"button\" id=\"reset-ac\">Resetuj A i C</button>\r\n    </div>\r\n\r\n    <div class=\"ajax-panel\">\r\n        <h3>Test połączenia z serwerem PHP</h3>\r\n        <button type=\"button\" id=\"check-server\">Sprawdź serwer</button>\r\n        <p id=\"server-status\" role=\"status\">Status: nie sprawdzono</p>\r\n    </div>\r\n</section>', 1),
(2, 'filmy', 'Filmy', '<h1>Materiały wideo i recenzje sprzętu</h1>\r\n\r\n<div class=\"videos-list\">\r\n    <article class=\"video-card\">\r\n        <h2>TOP 8 słuchawek gamingowych</h2>\r\n        <div class=\"video-frame\">\r\n            <iframe\r\n                src=\"https://www.youtube.com/embed/ECTQt2zNX2w?autoplay=0\"\r\n                title=\"TOP 8 słuchawek gamingowych\"\r\n                loading=\"lazy\"\r\n                allow=\"accelerometer; clipboard-write; encrypted-media; gyroscope; picture-in-picture\"\r\n                allowfullscreen></iframe>\r\n        </div>\r\n        <p><a href=\"https://www.youtube.com/watch?v=ECTQt2zNX2w\" target=\"_blank\" rel=\"noopener noreferrer\">Otwórz materiał bezpośrednio w serwisie YouTube</a></p>\r\n    </article>\r\n\r\n    <article class=\"video-card\">\r\n        <h2>Najlesze klawiatury</h2>\r\n        <div class=\"video-frame\">\r\n            <iframe\r\n                src=\"https://www.youtube.com/embed/zJLA_q7WFbE?autoplay=0\"\r\n                title=\"Najlepsze klawiatury dla gracza top 6\"\r\n                loading=\"lazy\"\r\n                allow=\"accelerometer; clipboard-write; encrypted-media; gyroscope; picture-in-picture\"\r\n                allowfullscreen></iframe>\r\n        </div>\r\n        <p><a href=\"https://www.youtube.com/watch?v=zJLA_q7WFbE\" target=\"_blank\" rel=\"noopener noreferrer\">Otwórz materiał bezpośrednio w serwisie YouTube</a></p>\r\n    </article>\r\n\r\n    <article class=\"video-card\">\r\n        <h2>TO NAJLEPSZA MYSZKA DO 250 zł w 2026 roku!</h2>\r\n        <div class=\"video-frame\">\r\n            <iframe\r\n                src=\"https://www.youtube.com/embed/nacCS7FlQ2E?autoplay=0\"\r\n                title=\"TO NAJLEPSZA MYSZKA DO 250 zł w 2026 roku!\"\r\n                loading=\"lazy\"\r\n                allow=\"accelerometer; clipboard-write; encrypted-media; gyroscope; picture-in-picture\"\r\n                allowfullscreen></iframe>\r\n        </div>\r\n        <p><a href=\"https://www.youtube.com/watch?v=nacCS7FlQ2E\" target=\"_blank\" rel=\"noopener noreferrer\">Otwórz materiał bezpośrednio w serwisie YouTube</a></p>\r\n    </article>\r\n</div>', 1),
(3, 'Kontakt', 'Kontakt', '<h1>Formularz kontaktowy i wycena</h1>\r\n\r\n<form id=\"order-form\" novalidate>\r\n    <div class=\"form-group\">\r\n        <label for=\"produkt-select\">Wybierz produkt:</label>\r\n        <select id=\"produkt-select\" name=\"produkt\">\r\n            <option value=\"klawiatura\">Klawiatura Mechaniczna (299,00 zł)</option>\r\n            <option value=\"mysz\">Mysz Bezprzewodowa (159,00 zł)</option>\r\n            <option value=\"sluchawki\">Słuchawki nauszne (249,00 zł)</option>\r\n        </select>\r\n    </div>\r\n\r\n    <div class=\"form-group\">\r\n        <label for=\"ilosc\">Ilość (1–5 szt.):</label>\r\n        <input type=\"number\" id=\"ilosc\" name=\"ilosc\" min=\"1\" max=\"5\" step=\"1\" value=\"1\" required>\r\n    </div>\r\n\r\n    <p id=\"price-preview\" class=\"price-preview\" aria-live=\"polite\">Szacowana wartość: 299,00 zł</p>\r\n\r\n    <div class=\"form-group\">\r\n        <label for=\"wiadomosc\">Treść zapytania (min. 10 znaków):</label>\r\n        <textarea id=\"wiadomosc\" name=\"wiadomosc\" rows=\"5\" required></textarea>\r\n        <p id=\"wiadomosc-error\" class=\"field-error\" role=\"alert\" hidden></p>\r\n    </div>\r\n\r\n    <button type=\"submit\">Wyślij zapytanie</button>\r\n</form>\r\n\r\n<section id=\"order-summary\" class=\"order-summary\" aria-live=\"polite\" hidden>\r\n    <h2>Podsumowanie zapytania</h2>\r\n    <p><strong>Produkt:</strong> <span id=\"summary-product\"></span></p>\r\n    <p><strong>Ilość:</strong> <span id=\"summary-quantity\"></span></p>\r\n    <p><strong>Wartość całkowita:</strong> <span id=\"summary-total\"></span></p>\r\n    <p><strong>Wiadomość:</strong> <span id=\"summary-message\"></span></p>\r\n</section>', 1),
(4, 'produkt', 'Produkt', '<article>\r\n    <h1>Klawiatura Mechaniczna</h1>\r\n    <img src=\"img/produkt1.jpg\" alt=\"Klawiatura Mechaniczna\" width=\"600\" height=\"400\">\r\n    <p>Cena: <strong>299 PLN</strong></p>\r\n    <p>Kompaktowa klawiatura mechaniczna zaprojektowana z myślą o wygodzie pisania i grania. Wyposażona w wytrzymałe przełączniki oraz konfigurowalne podświetlenie RGB.</p>\r\n\r\n    <h2>Specyfikacja techniczna</h2>\r\n    <ul>\r\n        <li>Układ klawiszy: 75% (82 klawisze)</li>\r\n        <li>Typ przełączników: Mechaniczne (liniowe)</li>\r\n        <li>Podświetlenie: RGB z 15 trybami świecenia</li>\r\n        <li>Łączność: Przewodowa USB-C (odpinany kabel)</li>\r\n    </ul>\r\n\r\n    <p><a href=\"index.php?idp=kontakt\">Zapytaj o produkt</a></p>\r\n</article>', 1),
(5, 'szkic', 'Strona robocza', '<p> Strona robocza </p>', 0);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `page_list`
--
ALTER TABLE `page_list`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_alias` (`alias`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `page_list`
--
ALTER TABLE `page_list`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
