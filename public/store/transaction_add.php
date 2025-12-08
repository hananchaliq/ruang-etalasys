<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

$customers = $pdo->query('SELECT * FROM customers ORDER BY name')->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $tx_date = $_POST['tx_date'];
   $type = $_POST['type'];
   $amount = (float) $_POST['amount'];
   $desc = $_POST['description'] ?: null;
   $customer_id = $_POST['customer_id'] ?: null;

   $stmt = $pdo->prepare("INSERT INTO transaction_logs 
      (tx_date,type,amount,description,customer_id,created_by) 
      VALUES (?,?,?,?,?,?)");
   $stmt->execute([$tx_date, $type, $amount, $desc, $customer_id, $_SESSION['user_id']]);

   header("Location:' . $base . 'public/store/transactions.php");
   exit;
}
?>

<div class="p-6">
   <h1 class="text-2xl mb-4">Add Transaction Note</h1>

   <form method="post" class="bg-gray-800 p-4 rounded max-w-lg">

      <label class="text-sm">Date</label>
      <input type="date" name="tx_date" value="<?= date('Y-m-d') ?>" required class="p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Type</label>
      <select name="type" required class="p-2 rounded bg-gray-700 mb-3">
         <option value="in">Pemasukan (In)</option>
         <option value="out">Pengeluaran (Out)</option>
      </select>

      <label class="text-sm">Amount</label>
      <input name="amount" type="number" step="0.01" required class="p-2 rounded bg-gray-700 mb-3">

      <label class="text-sm">Customer (optional)</label>
      <select name="customer_id" class="p-2 rounded bg-gray-700 mb-3">
         <option value="">-- None --</option>
         <?php foreach ($customers as $c): ?>
            <option value="<?= $c['id'] ?>"><?= e($c['name']) ?></option>
         <?php endforeach; ?>
      </select>

      <label class="text-sm">Description</label>
      <textarea name="description" class="w-full p-2 rounded bg-gray-700 mb-3"></textarea>

      <button class="bg-blue-700 px-4 py-2 rounded">Save</button>
      <a href="<?= $base ?>public/store/transactions.php" class="ml-2 text-gray-300">Cancel</a>
   </form>
</div>

<?php require '../../src/layout/footer.php'; ?>