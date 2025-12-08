<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

// ambil kategori dulu
$cats = $pdo->query('SELECT * FROM categories')->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $name = $_POST['name'];
   $category_id = $_POST['category_id'] ?: null;
   $price = (float) $_POST['price'];
   $stock = (int) $_POST['stock'];

   $stmt = $pdo->prepare('INSERT INTO products (name, category_id, price, stock) VALUES (?,?,?,?)');
   $stmt->execute([$name, $category_id, $price, $stock]);

   // redirect HARUS sebelum ada HTML
   header('Location: ' . $base . '/public/store/products.php');
   exit;
}

// layout HTML mulai di bawah sini
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>



<h1 class="text-2xl mb-4">Add Product</h1>
<form method="post" class="bg-gray-800 p-4 rounded">
   <label class="text-sm">Name</label>
   <input name="name" required class="w-full p-2 rounded bg-gray-700 mb-3">
   <label class="text-sm">Category</label>
   <select name="category_id" class="w-full p-2 rounded bg-gray-700 mb-3">
      <option value="">-- None --</option>
      <?php foreach ($cats as $c)
         echo '<option value="' . $c['id'] . '">' . e($c['name']) . '</option>'; ?>
   </select>
   <label class="text-sm">Price</label>
   <input name="price" type="number" step="0.01" class="w-full p-2 rounded bg-gray-700 mb-3">
   <label class="text-sm">Stock</label>
   <input name="stock" type="number" class="w-full p-2 rounded bg-gray-700 mb-3" value="0">
   <button class="bg-blue-700 px-4 py-2 rounded">Save</button>
</form>


<?php require '../../src/layout/footer.php'; ?>