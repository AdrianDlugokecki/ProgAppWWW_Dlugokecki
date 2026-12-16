<?php
declare(strict_types=1);

require_once __DIR__ . '/showpage.php';

$idProjektu = 'sklep-demo';
$wersjaProjektu = 'v1.5';

$aktywneIdp = 'glowna';
$kodOdpowiedzi = 200;
$tytulWidoku = '';
$komunikatBledu = '';
$trescPodstrony = '';
$pozycjeMenu = [];

if (isset($_GET['idp'])) {
    if (!is_string($_GET['idp'])) {
        $kodOdpowiedzi = 404;
        $aktywneIdp = '';
        $tytulWidoku = 'Nie znaleziono strony (404)';
        $komunikatBledu = 'Nie znaleziono podstrony (nieprawidłowy format parametru).';
    } elseif ($_GET['idp'] === '') {
        $aktywneIdp = 'glowna';
    } elseif (preg_match('/^[a-z0-9-]{1,20}$/', $_GET['idp']) === 1) {
        $aktywneIdp = $_GET['idp'];
    } else {
        $kodOdpowiedzi = 404;
        $aktywneIdp = '';
        $tytulWidoku = 'Nie znaleziono strony (404)';
        $komunikatBledu = 'Nie znaleziono żądanej podstrony (nieprawidłowy format adresu).';
    }
}


try {
    require_once __DIR__ . '/cfg.php';

    
    $stmtMenu = $pdo->query('SELECT alias, page_title FROM page_list WHERE status = 1 ORDER BY id ASC');
    $pozycjeMenu = $stmtMenu->fetchAll();

    if ($kodOdpowiedzi === 200) {
        $rekordStrony = PokazPodstrone($pdo, $aktywneIdp);

        if ($rekordStrony !== null) {
            $tytulWidoku = $rekordStrony['page_title'];
            $trescPodstrony = $rekordStrony['page_content'];
        } else {
            $kodOdpowiedzi = 404;
            $aktywneIdp = '';
            $tytulWidoku = 'Nie znaleziono strony (404)';
            $komunikatBledu = 'Nie znaleziono żądanej podstrony lub jest ona nieaktywna.';
        }
    }
}  catch (Throwable $e) {
    die('Błąd połączenia z bazą: ' . htmlspecialchars($e->getMessage()));
}

http_response_code($kodOdpowiedzi);
?>
<!DOCTYPE html>
<html lang="pl" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sklep - <?php echo htmlspecialchars($tytulWidoku, ENT_QUOTES, 'UTF-8'); ?></title>
    <link rel="stylesheet" href="css/style.css">
    <script src="js/main.js" defer></script>
    <script src="vendor/jquery-4.0.0.min.js" defer></script>
    <script src="js/lab3.js" defer></script>
</head>
<body>

    <header>
        <nav>
            <ul>
                <?php foreach ($pozycjeMenu as $pozycja): ?>
                    <?php
                    $aliasMenu = $pozycja['alias'];
                    $href = $aliasMenu === 'glowna' ? 'index.php' : 'index.php?idp=' . urlencode($aliasMenu);
                    $czyAktywny = ($kodOdpowiedzi === 200 && $aktywneIdp === $aliasMenu);
                    ?>
                    <li>
                        <a href="<?php echo htmlspecialchars($href, ENT_QUOTES, 'UTF-8'); ?>"<?php echo $czyAktywny ? ' aria-current="page"' : ''; ?>>
                            <?php echo htmlspecialchars($pozycja['page_title'], ENT_QUOTES, 'UTF-8'); ?>
                        </a>
                    </li>
                <?php endforeach; ?>
                <li><a href="lab4.php">Katalog PHP</a></li>
            </ul>
            <button type="button" id="theme-toggle" class="btn-theme" aria-pressed="false">Tryb ciemny</button>
        </nav>
    </header>

    <main>
        <?php if ($kodOdpowiedzi === 200): ?>
            <?php echo $trescPodstrony; ?>
        <?php else: ?>
            <section class="error-panel" role="alert">
                <h1><?php echo htmlspecialchars($tytulWidoku, ENT_QUOTES, 'UTF-8'); ?></h1>
                <p><?php echo htmlspecialchars($komunikatBledu, ENT_QUOTES, 'UTF-8'); ?></p>
                <p><a href="index.php">Wróć na stronę główną</a></p>
            </section>
        <?php endif; ?>
    </main>

    <footer>
        <p>Stopka strony | Projekt: <strong><?php echo htmlspecialchars($idProjektu, ENT_QUOTES, 'UTF-8'); ?></strong> (<?php echo htmlspecialchars($wersjaProjektu, ENT_QUOTES, 'UTF-8'); ?>)</p>
    </footer>

</body>
</html>
