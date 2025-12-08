<?php
// src/layout/sidebar.php
?>

<!-- HAMBURGER BUTTON (MOBILE & TABLET) -->
<div class="lg:hidden fixed top-4 left-4 z-50">
   <button id="menuBtn" class="p-2 text-white bg-[#20487c] rounded">
      <i class="fa-solid fa-bars text-2xl"></i>
   </button>
</div>

<div class="flex min-h-screen">

   <!-- SIDEBAR -->
   <aside id="sidebar"
      class="w-64 bg-[#20487c] text-white text-[14px] fixed inset-y-0 transform -translate-x-full lg:translate-x-0 transition-transform duration-300 z-40">

      <div class="p-4 flex items-start gap-3 border-b bg-gray-900">
         <img src="<?= $base ?>public/assets/img/logo1.png" alt="Logo" class="w-16 rounded">
         <div>
            <div class="font-bold text-lg leading-none pt-2">
               Ru<span class="text-[#5B89C5]">ang</span><br>
               Etala<span class="text-[#5B89C5]">sys</span>
            </div>
            <div class="text-xs text-blue-200 pt-2">Admin Panel</div>
         </div>
      </div>

      <nav class="mt-4 px-2">
         <a href="<?= $base ?>public/dashboard.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
               class="fa-solid fa-chart-pie"></i> Dashboard</a>

         <div class="mt-3 text-xs px-3 text-blue-200">STORE</div>
         <div class="ml-1">
            <a href="<?= $base ?>public/store/products.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-boxes-packing"></i> Products</a>
            <a href="<?= $base ?>public/store/transactions.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-newspaper"></i> Transaction Report</a>
            <a href="<?= $base ?>public/store/customers.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-user-group"></i> Customers</a>
         </div>

         <div class="mt-3 text-xs px-3 text-blue-200">WAREHOUSE</div>
         <div class="ml-1">
            <a href="<?= $base ?>public/warehouse/stock_list.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-clipboard-list"></i> Stock List</a>
            <a href="<?= $base ?>public/warehouse/stock_in.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-folder-plus"></i> Stock In</a>
            <a href="<?= $base ?>public/warehouse/stock_out.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-folder-minus"></i> Stock Out</a>
         </div>

         <div class="mt-3 text-xs px-3 text-blue-200">EMPLOYEES</div>
         <div class="ml-1">
            <a href="<?= $base ?>public/employees/employees.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-people-roof"></i> Employees</a>
            <a href="<?= $base ?>public/employees/attendance_report.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-book"></i> Attendance Report</a>
         </div>

         <div class="mt-3 text-xs px-3 text-blue-200">PARTNERS</div>
         <div class="ml-1">
            <a href="<?= $base ?>public/partners/clients.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-handshake"></i> Clients</a>
            <a href="partners/client_progress.php" class="block py-2 px-3 rounded hover:bg-[#0865A8]"><i
                  class="fa-solid fa-chart-simple"></i> Client Progress</a>
         </div>

         <div class="mt-6 px-3">
            <a href="<?= $base ?>public/logout.php" class="block py-2 px-3 rounded bg-red-600 hover:bg-red-700 text-center">Logout</a>
         </div>
      </nav>
   </aside>

   <!-- OVERLAY (HANYA MOBILE & TABLET) -->
   <div id="overlay" class="fixed inset-0 bg-black bg-opacity-50 hidden z-30 lg:hidden">
   </div>

   <main class="flex-1 lg:ml-64 p-6">
      <div class="max-w-7xl mx-auto">

         <script>
            const menuBtn = document.getElementById("menuBtn");
            const sidebar = document.getElementById("sidebar");
            const overlay = document.getElementById("overlay");

            menuBtn.addEventListener("click", () => {
               sidebar.classList.toggle("-translate-x-full");
               overlay.classList.toggle("hidden");
            });

            overlay.addEventListener("click", () => {
               sidebar.classList.add("-translate-x-full");
               overlay.classList.add("hidden");
            });
         </script>