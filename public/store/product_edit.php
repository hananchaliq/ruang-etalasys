<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

// Ambil ID produk
$id = $_GET['id'] ?? null;
if (!$id) {
   header('Location:' . $base . 'public/store/products.php');
   exit;
}

// UPDATE PRODUK
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

   if (isset($_POST['name'], $_POST['category_id'], $_POST['price'], $_POST['stock'])) {

      $name = $_POST['name'];
      $category_id = $_POST['category_id'];
      $price = (float) $_POST['price'];
      $stock = (int) $_POST['stock'];

      $stmt = $pdo->prepare('UPDATE products SET name=?, category_id=?, price=?, stock=? WHERE id=?');
      $stmt->execute([$name, $category_id, $price, $stock, $id]);

      header('Location: ' . $base . 'public/store/products.php');
      exit;
   }
}

// Ambil data produk
$prod = $pdo->prepare('SELECT * FROM products WHERE id=?');
$prod->execute([$id]);
$p = $prod->fetch();

if (!$p) {
   echo "<div class='text-red-500 p-4'>Product not found.</div>";
   exit;
}

$cats = $pdo->query('SELECT * FROM categories')->fetchAll();

require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>

<h1 class="text-2xl mb-4">Edit Product</h1>

<form method="post" class="bg-gray-800 p-4 rounded">

   <label class="text-sm">Name</label>
   <input name="name" required value="<?= e($p['name']) ?>"
      class="w-full p-2 rounded bg-gray-700 mb-3">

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
   <input name="price" type="number" step="0.01"
      value="<?= e($p['price']) ?>"
      class="w-full p-2 rounded bg-gray-700 mb-3">

   <label class="text-sm">Stock</label>
   <input name="stock" type="number" value="<?= e($p['stock']) ?>"
      class="w-full p-2 rounded bg-gray-700 mb-3">

   <button class="bg-blue-700 px-4 py-2 rounded">Update</button>
</form>

<?php require '../../src/layout/footer.php'; ?>
