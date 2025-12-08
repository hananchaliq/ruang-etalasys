<?php
// src/helpers.php
function e($v)
{
   if ($v === null)
      return '';
   return htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8');
}

function is_logged_in()
{
   return isset($_SESSION['user_id']);
}
function require_login()
{
   if (!is_logged_in()) {
      $base = 'https://ananfr.my.id/projects/ruang-etalasys/';
      header('Location:' . $base . 'public/login.php');
      exit;
   }
}


// flash
function flash_set($k, $v)
{
   $_SESSION['flash'][$k] = $v;
}
function flash_get($k)
{
   if (isset($_SESSION['flash'][$k])) {
      $v = $_SESSION['flash'][$k];
      unset($_SESSION['flash'][$k]);
      return $v;
   }
   return null;
}

?>
