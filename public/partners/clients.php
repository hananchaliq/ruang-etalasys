<?php
require '../../src/config.php';
require '../../src/helpers.php';
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
require_login();
$clients = $pdo->query('SELECT * FROM clients ORDER BY id DESC')->fetchAll();
?>


<div class="flex justify-between items-center mb-4">
   <h1 class="text-2xl">Clients</h1>
   <a href="<?= $base ?>public/partners/client_add.php" class="bg-blue-700 px-3 py-2 rounded">+ Add</a>
</div>
<div class="bg-gray-800 rounded p-3">
   <table class="w-full">
      <thead class="text-left text-sm text-blue-200">
         <tr>
            <th>ID</th>
            <th>Company</th>
            <th>Contact</th>
            <th>Start</th>
            <th>Duration</th>
            <th>Action</th>
         </tr>
      </thead>
      <tbody>
         <?php foreach ($clients as $c)
            echo '<tr class="border-b border-gray-700"><td class="p-2">' . $c['id'] . '</td><td class="p-2">' . e($c['company_name']) . '</td><td class="p-2">' . e($c['contact_person']) . '</td><td class="p-2">' . e($c['contract_start']) . '</td><td class="p-2">' . e($c['contract_duration_months']) . ' mo</td><td class="p-2"><a class="text-blue-300" href="<?= $base ?>public/partners/client_edit.php?id=' . $c['id'] . '">Edit</a></td></tr>'; ?>
      </tbody>
   </table>
</div>


<?php require '../../src/layout/footer.php'; ?>