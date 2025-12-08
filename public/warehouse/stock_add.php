<?php
require '../../src/config.php';
if (isset($_POST['save'])) {
   $stmt = $pdo->prepare("INSERT INTO warehouse_stock (item_name, qty, location) VALUES (?,?,?)");
   $stmt->execute([$_POST['item_name'], $_POST['qty'], $_POST['location']]);
   header('Location:' . $base . 'public/warehouse/stock_list.php');
   exit;
}
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>
<h1 class="text-2xl mb-6 font-semibold">Add Warehouse Item</h1>
<form method="POST" class="bg-gray-900 p-6 rounded grid gap-4 text-white">
   <input type="text" name="item_name" placeholder="Item Name" class="p-2 rounded bg-gray-800">
   <input type="number" name="qty" placeholder="Quantity" class="p-2 rounded bg-gray-800">
   <input type="text" name="location" placeholder="Location" class="p-2 rounded bg-gray-800">
   <button name="save" class="bg-blue-700 px-4 py-2 rounded text-white">Save</button>
</form>
<?php require '../../src/layout/footer.php'; ?>