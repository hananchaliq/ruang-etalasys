<?php
require 'src/config.php';
require 'src/helpers.php';
if (is_logged_in())
   header('Location:' . $base . 'public/dashboard.php');
header('Location:' . $base . 'public/login.php');
exit;
?>