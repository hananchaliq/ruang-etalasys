<?php
require '../../src/config.php';
require '../../src/helpers.php';
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
require_login();

$id = $_GET['id'] ?? null;
if (!$id)
   die('Client not found');

$stmt = $pdo->prepare('SELECT * FROM clients WHERE id = ?');
$stmt->execute([$id]);
$client = $stmt->fetch();

if (!$client)
   die('Client not found');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $stmt = $pdo->prepare('UPDATE clients SET company_name=?, contact_person=?, email=?, phone=?, contract_start=?, contract_duration_months=?, targets=?, segment_focus=? WHERE id=?');
   $stmt->execute([
      $_POST['company_name'],
      $_POST['contact_person'],
      $_POST['email'],
      $_POST['phone'],
      $_POST['contract_start'],
      $_POST['contract_duration_months'],
      $_POST['targets'],
      $_POST['segment_focus'],
      $id
   ]);
   header('Location: clients.php');
   exit;
}
?>

<h1 class="text-2xl mb-4">Edit Client</h1>
<form method="post" class="bg-gray-800 p-4 rounded space-y-3 text-gray-200">
   <input name="company_name" placeholder="Company Name" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['company_name']) ?>" required>
   <input name="contact_person" placeholder="Contact Person" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['contact_person']) ?>">
   <input name="email" placeholder="Email" type="email" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['email']) ?>">
   <input name="phone" placeholder="Phone" class="w-full p-2 rounded bg-gray-700" value="<?= e($client['phone']) ?>">
   <input name="contract_start" type="date" placeholder="Contract Start" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['contract_start']) ?>">
   <input name="contract_duration_months" type="number" placeholder="Duration (months)"
      class="w-full p-2 rounded bg-gray-700" value="<?= e($client['contract_duration_months']) ?>">
   <input name="targets" placeholder="Targets (comma separated)" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['targets']) ?>">
   <input name="segment_focus" placeholder="Segment Focus" class="w-full p-2 rounded bg-gray-700"
      value="<?= e($client['segment_focus']) ?>">
   <button type="submit" class="bg-blue-700 px-3 py-2 rounded">Save Changes</button>
</form>

<?php require '../../src/layout/footer.php'; ?>