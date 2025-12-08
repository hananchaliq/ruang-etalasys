<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

$employees = $pdo->query("SELECT * FROM employees ORDER BY name")->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $employee_id = $_POST['employee_id'];
   $date = $_POST['date'];
   $status = $_POST['status'];
   $note = $_POST['note'] ?: null;

   $stmt = $pdo->prepare("INSERT INTO attendance (employee_id,date,status,note) VALUES (?,?,?,?)");
   $stmt->execute([$employee_id, $date, $status, $note]);

   header('Location:' . $base . 'public/employees/attendance_report.php');
   exit;
}
?>

<div class="p-6">
   <h1 class="text-2xl mb-4">Add Attendance</h1>

   <form method="post" class="bg-gray-800 p-4 rounded max-w-lg">

      <label class="text-sm">Employee</label>
      <select name="employee_id" required class="p-2 rounded bg-gray-700 mb-3">
         <?php foreach ($employees as $e): ?>
            <option value="<?= $e['id'] ?>"><?= e($e['name']) ?></option>
         <?php endforeach; ?>
      </select>

      <label class="text-sm">Date</label>
      <input type="date" name="date" required value="<?= date('Y-m-d') ?>" class="w-full p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Status</label>
      <select name="status" required class="w-full p-2 rounded bg-gray-700 mb-3">
         <option value="present">Present</option>
         <option value="absent">Absent</option>
         <option value="late">Late</option>
         <option value="leave">Leave</option>
      </select>

      <label class="text-sm">Note (optional)</label>
      <textarea name="note" class="w-full p-2 rounded bg-gray-700 mb-3"></textarea>

      <button class="bg-blue-700 px-4 py-2 rounded">Save</button>
   </form>
</div>

<?php require '../../src/layout/footer.php'; ?>