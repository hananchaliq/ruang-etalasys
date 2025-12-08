<?php
$host = '103.160.37.195';
$db = 'aira_nan_ruang_etalasys';
$user = 'aira_nan';
$pass = 'hanan_chaliq';
$charset = 'utf8mb4';
$base = 'https://ananfr.my.id/projects/ruang-etalasys/';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";

try {
   $pdo = new PDO($dsn, $user, $pass);
} catch (Exception $e) {
   echo 'DB Connection failed: ' . $e->getMessage();
   exit;
}

session_start();
