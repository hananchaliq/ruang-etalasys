<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

$id = $_GET['id'] ?? null;
if (!$id)
   header('Location: transactions.php');

$stmt = $pdo->prepare("SELECT * FROM transaction_logs WHERE id = ?");
$stmt->execute([$id]);
$tx = $stmt->fetch();
if (!$tx) {
   echo "<div class='p-4 text-red-500'>Transaction not found.</div>";
   require '../../src/layout/footer.php';
   exit;
}

$customers = $pdo->query("SELECT * FROM customers ORDER BY name")->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $tx_date = $_POST['tx_date'];
   $type = $_POST['type'];
   $amount = (float) $_POST['amount'];
   $desc = $_POST['description'] ?: null;
   $customer_id = $_POST['customer_id'] ?: null;

   $u = $pdo->prepare("UPDATE transaction_logs 
        SET tx_date=?, type=?, amount=?, description=?, customer_id=? 
        WHERE id=?");
   $u->execute([$tx_date, $type, $amount, $desc, $customer_id, $id]);

   header("Location:' . $base . 'public/store/transactions.php");
   exit;
}
?>

<div class="p-6">
   <h1 class="text-2xl mb-4">Edit Transaction</h1>

   <form method="post" class="bg-gray-800 p-4 rounded max-w-lg">

      <label class="text-sm">Date</label>
      <input type="date" name="tx_date" value="<?= e($tx['tx_date']) ?>" required class="p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Type</label>
      <select name="type" class="p-2 rounded bg-gray-700 mb-3">
         <option value="in" <?= $tx['type'] === 'in' ? 'selected' : '' ?>>Pemasukan</option>
         <option value="out" <?= $tx['type'] === 'out' ? 'selected' : '' ?>>Pengeluaran</option>
      </select>

      <label class="text-sm">Amount</label>
      <input name="amount" type="number" step="0.01" required value="<?= e($tx['amount']) ?>"
         class="p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Customer</label>
      <select name="customer_id" class="p-2 rounded bg-gray-700 mb-3">
         <option value="">-- None --</option>
         <?php foreach ($customers as $c): ?>
            <option value="<?= $c['id'] ?>" <?= $tx['customer_id'] == $c['id'] ? 'selected' : '' ?>>
               <?= e($c['name']) ?>
            </option>
         <?php endforeach; ?>
      </select>

      <label class="text-sm">Description</label>
      <textarea name="description" class="w-full p-2 rounded bg-gray-700 mb-3"><?= e($tx['description']) ?></textarea>

      <button class="bg-blue-700 px-4 py-2 rounded">Update</button>
   </form>
</div>

<?php require '../../src/layout/footer.php'; ?>