<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
$stock = $pdo->query('SELECT * FROM products ORDER BY id DESC')->fetchAll();

require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>


<h1 class="text-2xl mb-6 font-bold">Stock List</h1>
<div class="bg-gray-800 rounded shadow overflow-x-auto">
   <table class="w-full table-auto">
      <thead class="bg-blue-900 text-white rounded">
         <tr>
            <th class="p-3">ID</th>
            <th class="p-3 text-left">Name</th>
            <th class="p-3">Stock</th>
         </tr>
      </thead>
      <tbody class="text-center">
         <?php foreach ($stock as $s)
            echo '<tr class="border-b border-gray-700"><td class="p-2">' . $s['id'] . '</td><td class="p-2 text-left">' . e($s['name']) . '</td><td class="p-2">' . e($s['stock']) . '</td></tr>'; ?>
      </tbody>
   </table>
</div>


<?php require '../../src/layout/footer.php'; ?>