Wymagania
- Serwer WWW z obsługą PHP 8.x oraz rozszerzeniem `pdo_mysql`, np. XAMPP
- Serwer bazy danych MariaDB / MySQL

Instrukcja uruchomienia
1. Uruchom usługi Apache oraz MySQL w panelu XAMPP.
2. W phpMyAdmin utwórz bazę danych `moja_strona` z kodowaniem `utf8mb4_unicode_ci`.
3. Zaimportuj strukturę tabeli z pliku `sql/schema.sql`, a następnie przykładowe dane z pliku `sql/seed.sql`.
4. Utwórz w bazie użytkownika z ograniczonymi uprawnieniami tylko do odczytu `SELECT` na `moja_strona.page_list`, np. `cms_reader`.
5. Skopiuj plik `cfg.example.php` jako `cfg.php` i wpisz w nim poprawne dane logowania do bazy danych: `$dbHost`, `$dbPort`, `$dbName`, `$dbUser`, `$dbPass`.
6. Otwórz w przeglądarce adres `http://localhost/lab6/index.php`.

Struktura projektu
- `index.php` – główny kontroler widoku, walidacja parametru `idp`, generowanie menu i obsługa kodów odpowiedzi HTTP 200, 404, 500
- `showpage.php` – funkcja `PokazPodstrone` pobierająca aktywną podstronę z bazy za pomocą zapytania przygotowanego PDO
- `cfg.example.php` – przykładowy szablon konfiguracji połączenia z bazą danych
- `admin/admin.php` – szkielet przyszłego panelu administracyjnego
- `sql/schema.sql` – definicja struktury tabeli `page_list`
- `sql/seed.sql` – początkowe rekordy podstron: `glowna`, `produkt`, `kontakt`, `filmy` oraz nieaktywny `szkic`
- `css/`, `js/`, `img/`, `vendor/` – zasoby statyczne interfejsu

Podsumowanie wykonanych testów
- Kod 200 OK: Poprawne wczytywanie treści oraz podświetlanie aktywnej pozycji menu `aria-current="page"` dla podstron opublikowanych ze statusem `1`: `index.php`, `?idp=produkt`, `?idp=kontakt`, `?idp=filmy`.
- od 404 Not Found: Poprawna obsługa nieistniejących adresów `?idp=nieistnieje`, nieprawidłowego formatu parametru oraz podstron nieopublikowanych ze statusem `0` dla `?idp=szkic`.
- Kod 500 Internal Server Error: Poprawne przechwycenie wyjątku `PDOException` przy błędnym haśle w `cfg.php` bez ujawniania danych wrażliwych użytkownikowi.
