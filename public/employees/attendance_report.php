<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

// filters
$from = $_GET['from'] ?? '2025-01-01';
$to = $_GET['to'] ?? '2026-01-01';

$emp = $_GET['employee_id'] ?? '';

$sql = "SELECT a.id, a.employee_id, a.date, a.status, a.note,
        e.name AS employee_name
        FROM attendance a 
        JOIN employees e ON a.employee_id = e.id
        WHERE a.date BETWEEN ? AND ?";


$params = [$from, $to];

if ($emp !== '') {
   $sql .= " AND a.employee_id = ?";
   $params[] = $emp;
}

$sql .= " ORDER BY a.date ASC";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$rows = $stmt->fetchAll();

// list employees
$employees = $pdo->query("SELECT id, name FROM employees ORDER BY name")->fetchAll();

require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>

<div class="py-1">
   <h1 class="text-2xl mb-4">Attendance Report</h1>

   <form method="get" class="flex gap-2 items-end mb-4">
      <div>
         <label class="text-sm">From</label>
         <input type="date" name="from" value="<?= e($from) ?>" class="p-2 rounded bg-gray-700">
      </div>
      <div>
         <label class="text-sm">To</label>
         <input type="date" name="to" value="<?= e($to) ?>" class="p-2 rounded bg-gray-700">
      </div>
      <div>
         <label class="text-sm">Employee</label>
         <select name="employee_id" class="p-2 rounded bg-gray-700">
            <option value="">All</option>
            <?php foreach ($employees as $e): ?>
               <option value="<?= $e['id'] ?>" <?= $emp == $e['id'] ? 'selected' : '' ?>>
                  <?= e($e['name']) ?>
               </option>
            <?php endforeach; ?>
         </select>
      </div>
      <button class="bg-blue-700 px-4 py-2 rounded">Filter</button>
      <a href="<?= $base ?>public/employees/attendance_add.php" class="bg-green-600 px-4 py-2 rounded ml-auto">+ Add Attendance</a>
   </form>

   <div class="bg-gray-800 rounded p-4 overflow-x-auto">
      <table class="w-full text-left">
         <thead class="text-blue-300 text-sm">
            <tr>
               <th class="p-2">Date</th>
               <th class="p-2">Employee</th>
               <th class="p-2">Status</th>
               <th class="p-2">Note</th>
               <th class="p-2">Action</th>
            </tr>
         </thead>
         <tbody>
            <?php foreach ($rows as $r): ?>
               <tr class="border-b border-gray-700">
                  <td class="p-2"><?= e($r['date']) ?></td>
                  <td class="p-2"><?= e($r['employee_name']) ?></td>
                  <td class="p-2">
                     <?php
                     $color = [
                        'present' => 'text-green-400',
                        'absent' => 'text-red-400',
                        'late' => 'text-yellow-300',
                        'leave' => 'text-blue-300'
                     ][$r['status']];
                     ?>
                     <span class="<?= $color ?>"><?= ucfirst($r['status']) ?></span>
                  </td>
                  <td class="p-2"><?= e($r['note']) ?></td>
                  <td class="p-2">
                     <a href="<?= $base ?>public/employees/attendance_edit.php?id=<?= $r['id'] ?>" class="text-blue-300">Edit</a>
                     <a onclick="return confirm('Delete entry?')" href="<?= $base ?>public/employees/attendance_delete.php?id=<?= $r['id'] ?>"
                        class="text-red-400 ml-2">Delete</a>
                  </td>
               </tr>
            <?php endforeach ?>
         </tbody>
      </table>
   </div>

</div>

<?php require '../../src/layout/footer.php'; ?>