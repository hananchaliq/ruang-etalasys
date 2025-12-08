<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

$id = $_GET['id'] ?? null;
if (!$id)
   header('Location:' . $base . 'public/employees/attendance_report.php');

$stmt = $pdo->prepare("SELECT * FROM attendance WHERE id=?");
$stmt->execute([$id]);
$a = $stmt->fetch();
if (!$a)
   exit("Not found");

$employees = $pdo->query("SELECT * FROM employees ORDER BY name")->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $employee_id = $_POST['employee_id'];
   $date = $_POST['date'];
   $status = $_POST['status'];
   $note = $_POST['note'] ?: null;

   $upd = $pdo->prepare("UPDATE attendance SET employee_id=?, date=?, status=?, note=? WHERE id=?");
   $upd->execute([$employee_id, $date, $status, $note, $id]);

   header('Location:at' . $base . 'public/employees/attendance_report.php');
   exit;
}
?>

<div class="p-6">
   <h1 class="text-2xl mb-4">Edit Attendance</h1>

   <form method="post" class="bg-gray-800 p-4 rounded max-w-lg">

      <label class="text-sm">Employee</label>
      <select name="employee_id" required class="p-2 rounded bg-gray-700 mb-3">
         <?php foreach ($employees as $e): ?>
            <option value="<?= $e['id'] ?>" <?= $e['id'] == $a['employee_id'] ? 'selected' : '' ?>>
               <?= e($e['name']) ?>
            </option>
         <?php endforeach; ?>
      </select>

      <label class="text-sm">Date</label>
      <input type="date" name="date" value="<?= e($a['date']) ?>" class="w-full p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Status</label>
      <select name="status" required class="w-full p-2 rounded bg-gray-700 mb-3">
         <option value="present" <?= $a['status'] == 'present' ? 'selected' : '' ?>>Present</option>
         <option value="absent" <?= $a['status'] == 'absent' ? 'selected' : '' ?>>Absent</option>
         <option value="late" <?= $a['status'] == 'late' ? 'selected' : '' ?>>Late</option>
         <option value="leave" <?= $a['status'] == 'leave' ? 'selected' : '' ?>>Leave</option>
      </select>

      <label class="text-sm">Note</label>
      <textarea name="note" class="w-full p-2 rounded bg-gray-700 mb-3"><?= e($a['note']) ?></textarea>

      <button class="bg-blue-700 px-4 py-2 rounded">Update</button>
   </form>
</div>

<?php require '../../src/layout/footer.php'; ?>