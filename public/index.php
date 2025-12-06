<?php
require '../src/config.php';
require '../src/helpers.php';
if (is_logged_in())
   header('Location: /dashboard.php');
header('Location: /login.php');
exit;
?>