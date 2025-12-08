<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
$emps = $pdo->query('SELECT * FROM employees ORDER BY id DESC')->fetchAll();

require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>


<div class="flex justify-between items-center mb-6">
   <h1 class="text-2xl font-bold">Employees</h1>
   <a href="<?= $base ?>public/employees/employee_add.php" class="bg-blue-700 px-3 py-2 rounded">+ Add</a>
</div>
<div class="bg-gray-800 rounded overflow-x-auto ">
   <table class="w-full">
      <thead class="bg-blue-900 text-md text-white">
         <tr>
            <th class="p-3">ID</th>
            <th class="p-3">Name</th>
            <th class="p-3">Position</th>
            <th class="p-3">Joined</th>
            <th class="p-3">Action</th>
         </tr>
      </thead>
      <tbody class="text-center">
         <?php foreach ($emps as $e)
            echo '<tr class="border-b border-gray-700"><td class="p-2">' . $e['id'] . '</td><td class="p-2 text-left">' . e($e['name']) . '</td><td class="p-2">' . e($e['position']) . '</td><td class="p-2">' . e($e['joined_date']) . '</td><td class="p-2"><a class="text-blue-300" href="<?= $base ?>public/employees/employee_edit.php?id=' . $e['id'] . '">Edit</a></td></tr>'; ?>
      </tbody>
   </table>
</div>


<?php require '../../src/layout/footer.php'; ?>