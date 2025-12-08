<?php
require '../../src/config.php';
require '../../src/helpers.php';
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
require_login();
$products = $pdo->query('SELECT p.*, c.name as cat FROM products p LEFT JOIN categories c ON p.category_id=c.id ORDER BY p.id DESC')->fetchAll();
?>


<div class="flex justify-between items-center mb-6">
   <h1 class="text-2xl font-semibold">Products</h1>
   <a href="<?= $base ?>public/store/product_add.php" class="bg-blue-700 text-white px-4 py-2 rounded">+ New Product</a>
</div>


<div class="bg-gray-800 rounded shadow overflow-x-auto">
   <table class="w-full table-auto">
      <thead class="bg-blue-900 text-white">
         <tr>
            <th class="p-3">ID</th>
            <th class="p-3 text-left">Name</th>
            <th class="p-3">Category</th>
            <th class="p-3 text-left">Price</th>
            <th class="p-3 ">Stock</th>
            <th class="p-3">Action</th>
         </tr>
      </thead>
      <tbody class="text-center">
         <?php foreach ($products as $p): ?>
            <tr class="border-b border-gray-700 hover:bg-gray-700 ">
               <td class="p-3"><?= e($p['id']) ?></td>
               <td class="p-3 text-left"><?= e($p['name']) ?></td>
               <td class="p-3"><?= e($p['cat']) ?></td>
               <td class="p-3 text-left">Rp <?= number_format($p['price']) ?></td>
               <td class="p-3 text-center"><?= e($p['stock']) ?></td>
               <td class="p-3 flex gap-3 justify-center">
                  <!-- Tombol Edit -->
                  <a href="<?= $base ?>public/store/product_edit.php?id=<?= $p['id'] ?>"
                     class="text-blue-300 hover:text-blue-400">Edit</a>

                  <!-- Tombol Delete -->
                  <form method="post" action="<?= $base ?>public/store/product_delete.php"
                     onsubmit="return confirm('Yakin hapus produk ini?');">
                     <input type="hidden" name="id" value="<?= $p['id'] ?>">
                     <button type="submit" class="text-red-400 hover:text-red-500">
                        Delete
                     </button>
                  </form>

               </td>

            </tr>
         <?php endforeach; ?>
      </tbody>
   </table>
</div>


<?php require '../../src/layout/footer.php'; ?>