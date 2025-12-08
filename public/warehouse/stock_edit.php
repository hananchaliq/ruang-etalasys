<?php
require '../../src/config.php';
$id = $_GET['id'];
$data = $pdo->query("SELECT * FROM warehouse_stock WHERE id=$id")->fetch();
if (isset($_POST['save'])) {
   $stmt = $pdo->prepare("UPDATE warehouse_stock SET item_name=?, qty=?, location=? WHERE id=?");
   $stmt->execute([$_POST['item_name'], $_POST['qty'], $_POST['location'], $id]);
   header('Location:' . $base . 'public/warehouse/stock_list.php');
   exit;
}
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>
<h1 class="text-2xl mb-6 font-semibold">Edit Warehouse Item</h1>
<form method="POST" class="bg-gray-900 p-6 rounded grid gap-4 text-white">
   <input type="text" name="item_name" value="<?php echo $data['item_name']; ?>" class="p-2 rounded bg-gray-800">
   <input type="number" name="qty" value="<?php echo $data['qty']; ?>" class="p-2 rounded bg-gray-800">
   <input type="text" name="location" value="<?php echo $data['location']; ?>" class="p-2 rounded bg-gray-800">
   <button name="save" class="bg-blue-700 px-4 py-2 rounded text-white">Update</button>
</form>
<?php require '../../src/layout/footer.php'; ?>