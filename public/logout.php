<?php
require 'src/config.php';
session_destroy();
header('Location:' . $base . 'public/login.php');
exit;
?>