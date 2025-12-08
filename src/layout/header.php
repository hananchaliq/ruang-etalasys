<?php
// src/layout/header.php
?>
<!doctype html>
<html lang="en" class="dark">

<head>
   <meta charset="utf-8" />
   <meta name="viewport" content="width=device-width,initial-scale=1" />
   <title>Ruang Etalasys</title>
   <link rel="shortcut icon" href="<?= $base ?>public/assets/img/logo1.png" type="image/x-icon">
   <!-- Tailwind CDN (standalone) -->
   <script src="https://cdn.tailwindcss.com"></script>
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
      integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
      crossorigin="anonymous" referrerpolicy="no-referrer" />
   <style>
      @font-face {
         font-family: 'Poppins';
         src: url(<?= $base ?>public/assets/fonts/Poppins-Regular.ttf);
      }

      body {
         font-family: 'Poppins';
      }
   </style>
   <!-- Optional: include Chart.js where needed; modules will also include it via CDN per page -->
</head>

<body class="bg-gray-900 text-gray-100">