<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

// filters
$from = $_GET['from'] ?? date('Y-07-01');
$to = $_GET['to'] ?? date('Y-m-d');
$type = $_GET['type'] ?? ''; // '', 'in', 'out'

// build query
$sql = "SELECT tl.*, c.name AS customer_name, u.username AS created_by_name
        FROM transaction_logs tl
        LEFT JOIN customers c ON tl.customer_id = c.id
        LEFT JOIN users u ON tl.created_by = u.id
        WHERE tl.tx_date BETWEEN ? AND ? ";
$params = [$from, $to];
if ($type === 'in' || $type === 'out') {
   $sql .= " AND tl.type = ? ";
   $params[] = $type;
}
$sql .= " ORDER BY tl.tx_date ASC, tl.id ASC";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$rows = $stmt->fetchAll();

$running = 0;
?>
<div class="py-1">
   <h1 class="text-2xl mb-4">Transaction Journal</h1>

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
         <label class="text-sm">Type</label>
         <select name="type" class="p-2 rounded bg-gray-700">
            <option value="">All</option>
            <option value="in" <?= $type === 'in' ? 'selected' : '' ?>>Pemasukan</option>
            <option value="out" <?= $type === 'out' ? 'selected' : '' ?>>Pengeluaran</option>
         </select>
      </div>
      <button class="bg-blue-700 px-3 py-2 rounded">Filter</button>
      <a href="<?= $base ?>public/store/transaction_add.php" class="bg-green-600 px-4 py-2 rounded ml-auto">+ Add Note</a>
   </form>

   <div class="bg-gray-800 rounded p-3 overflow-x-auto">
      <table class="w-full text-left">
         <thead class="text-blue-200 text-sm">
            <tr>
               <th class="p-2">Date</th>
               <th class="p-2">Type</th>
               <th class="p-2">Description</th>
               <th class="p-2">Customer</th>
               <th class="p-2">Debit (In)</th>
               <th class="p-2">Credit (Out)</th>
               <th class="p-2">Running Balance</th>
               <th class="p-2">Action</th>
            </tr>
         </thead>
         <tbody>
            <?php foreach ($rows as $r):
               if ($r['type'] === 'in') {
                  $running += (float) $r['amount'];
                  $debit = number_format($r['amount'], 2, ',', '.');
                  $credit = '-';
               } else {
                  $running -= (float) $r['amount'];
                  $debit = '-';
                  $credit = number_format($r['amount'], 2, ',', '.');
               }
               ?>
               <tr class="border-b border-gray-700">
                  <td class="p-2"><?= e($r['tx_date']) ?></td>
                  <td class="p-2"><?= $r['type'] === 'in' ? 'Pemasukan' : 'Pengeluaran' ?></td>
                  <td class="p-2"><?= e($r['description']) ?></td>
                  <td class="p-2"><?= e($r['customer_name']) ?></td>
                  <td class="p-2"><?= $debit ?></td>
                  <td class="p-2"><?= $credit ?></td>
                  <td class="p-2"><?= number_format($running, 2, ',', '.') ?></td>
                  <td class="p-2">
                     <a href="<?= $base ?>public/store/transaction_edit.php?id=<?= $r['id'] ?>" class="text-blue-300">Edit</a>
                     <a href="<?= $base ?>public/store/transaction_delete.php?id=<?= $r['id'] ?>" class="text-red-400 ml-2"
                        onclick="return confirm('Delete this record?')">Delete</a>
                  </td>
               </tr>
            <?php endforeach; ?>
         </tbody>
      </table>
   </div>
</div>

<?php require '../../src/layout/footer.php'; ?>