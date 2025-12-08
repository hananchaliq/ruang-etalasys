<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

$id = $_GET['id'] ?? null;

if ($id) {
   $stmt = $pdo->prepare("DELETE FROM transaction_logs WHERE id = ?");
   $stmt->execute([$id]);
}

header('Location:' . $base . 'public/store/transactions.php');
exit;
