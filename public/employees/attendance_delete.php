<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

$id = $_GET['id'] ?? null;

if ($id) {
   $del = $pdo->prepare("DELETE FROM attendance WHERE id=?");
   $del->execute([$id]);
}

header('Location:' . $base . 'public/employees/attendance_report.php');
exit;
