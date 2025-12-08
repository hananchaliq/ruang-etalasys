<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login(); // login dulu, sebelum output

// ambil product list dulu
$products = $pdo->query('SELECT * FROM products')->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

   $pid = $_POST['product_id'];
   $qty = (int) $_POST['qty'];

   $stmt = $pdo->prepare('UPDATE products SET stock = stock - ? WHERE id = ?');
   $stmt->execute([$qty, $pid]);

   // redirect harus sebelum HTML keluar
   header('Location: ' . $base . 'warehouse/stock_list.php');
   exit;
}

// ---- HTML MULAI DI BAWAH SINI ---- //
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>

<h1 class="text-2xl mb-4">Stock Out</h1>
<form method="post" class="bg-gray-800 p-4 rounded">
   <label>Product</label>
   <select name="product_id"
      class="w-full p-2 rounded bg-gray-700 mb-3"><?php foreach ($products as $p)
         echo '<option value="' . $p['id'] . '">' . e($p['name']) . '</option>'; ?></select>
   <label>Qty</label>
   <input name="qty" type="number" value="1" class="w-full p-2 rounded bg-gray-700 mb-3">
   <button class="bg-blue-700 px-3 py-2 rounded">Remove Stock</button>
</form>


<?php require '../../src/layout/footer.php'; ?>