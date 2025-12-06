<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';

$id = $_GET['id'] ?? null;
if (!$id) {
   header('Location: products.php');
   exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

   // DELETE
   if (isset($_POST['delete'])) {
      $del = $pdo->prepare('DELETE FROM products WHERE id=?');
      $del->execute([$id]);
      header('Location: products.php');
      exit;
   }

   // UPDATE
   if (isset($_POST['name'], $_POST['category_id'], $_POST['price'], $_POST['stock'])) {
      $name = $_POST['name'];
      $category_id = $_POST['category_id'];
      $price = (float) $_POST['price'];
      $stock = (int) $_POST['stock'];

      $stmt = $pdo->prepare('UPDATE products SET name=?, category_id=?, price=?, stock=? WHERE id=?');
      $stmt->execute([$name, $category_id, $price, $stock, $id]);

      header('Location: products.php');
      exit;
   }
}

$prod = $pdo->prepare('SELECT * FROM products WHERE id=?');
$prod->execute([$id]);
$p = $prod->fetch();

if (!$p) {
   echo "<div class='text-red-500 p-4'>Product not found.</div>";
   require '../../src/layout/footer.php';
   exit;
}

$cats = $pdo->query('SELECT * FROM categories')->fetchAll();

?>


<h1 class="text-2xl mb-4">Edit Product</h1>

<form method="post" class="bg-gray-800 p-4 rounded">

   <label class="text-sm">Name</label>
   <input name="name" required value="<?= e($p['name']) ?>" class="w-full p-2 rounded bg-gray-700 mb-3">

   <label class="text-sm">Category</label>
   <select name="category_id" required class="p-2 bg-gray-700 rounded w-full">
      <option value="">-- Pilih Kategori --</option>
      <?php foreach ($cats as $c): ?>
         <option value="<?= $c['id'] ?>" <?= ($c['id'] == $p['category_id']) ? 'selected' : '' ?>>
            <?= e($c['name']) ?>
         </option>
      <?php endforeach; ?>
   </select>

   <label class="text-sm">Price</label>
   <input name="price" type="number" step="0.01" value="<?= e($p['price']) ?>"
      class="w-full p-2 rounded bg-gray-700 mb-3">

   <label class="text-sm">Stock</label>
   <input name="stock" type="number" value="<?= e($p['stock']) ?>" class="w-full p-2 rounded bg-gray-700 mb-3">

   <button class="bg-blue-700 px-4 py-2 rounded">Update</button>
</form>

<form method="post" onsubmit="return confirm('Yakin hapus produk ini?');" class="mt-3">
   <input type="hidden" name="delete" value="1">
   <button class="bg-red-700 px-4 py-2 rounded">Delete</button>
</form>


<?php require '../../src/layout/footer.php'; ?>