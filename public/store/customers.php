<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
$customers = $pdo->query('SELECT * FROM customers ORDER BY id DESC')->fetchAll();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>


<div class="flex justify-between items-center mb-4">
   <h1 class="text-2xl">Customers</h1>
   <a href="<?= $base ?>public/store/customer_add.php" class="bg-blue-700 px-3 py-2 rounded">+ Add</a>
</div>


<div class="bg-gray-800 rounded p-3">
   <table class="w-full">
      <thead class="text-left text-sm text-blue-200">
         <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Address</th>
         </tr>
      </thead>
      <tbody>
         <?php foreach ($customers as $c)
            echo '<tr class="border-b border-gray-700"><td class="p-2">' . $c['id'] . '</td><td class="p-2">' . e($c['name']) . '</td><td class="p-2">' . e($c['phone']) . '</td><td class="p-2">' . e($c['address']) . '</td></tr>'; ?>
      </tbody>
   </table>
</div>


<?php require '../../src/layout/footer.php'; ?>