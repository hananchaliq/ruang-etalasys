<?php
$password = "hananchaliq";
$hash = password_hash($password, PASSWORD_DEFAULT);

echo $hash;
?>
