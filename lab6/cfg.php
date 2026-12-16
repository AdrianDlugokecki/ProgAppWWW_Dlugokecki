<?php
$dbHost = '127.0.0.1';
$dbPort = '3306';
$dbName = 'moja_strona';
$dbUser = 'cms_reader';
$dbPass = 'Genesis05!@#$';

$dsn = "mysql:host=$dbHost;port=$dbPort;dbname=$dbName;charset=utf8mb4";
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_EMULATE_PREPARES => false,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];

$pdo = new PDO($dsn, $dbUser, $dbPass, $options);
