<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

$id = $_POST['id'] ?? null;
if (!$id) {
   header('Location: ' . $base . 'public/store/products.php');
   exit;
}

// Hapus data
$del = $pdo->prepare('DELETE FROM products WHERE id=?');
$del->execute([$id]);

// Reindex ID
$pdo->query("SET @row = 0");
$pdo->query("UPDATE products SET id = (@row := @row + 1) ORDER BY id");
$pdo->query("ALTER TABLE products AUTO_INCREMENT = 1");

// Balik
header('Location: ' . $base . 'public/store/products.php');
exit;
