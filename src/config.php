<?php
$host = 'localhost';
$db = 'if0_40593451_nan_ruang_etalasys';
$user = 'if0_40593451';
$pass = 'nl3cLPqv8AePm';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";

try {
   $pdo = new PDO($dsn, $user, $pass);
} catch (Exception $e) {
   echo 'DB Connection failed: ' . $e->getMessage();
   exit;
}

session_start();
