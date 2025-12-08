<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $name = $_POST['name'];
   $position = $_POST['position'];
   $email = $_POST['email'];
   $phone = $_POST['phone'];
   $address = $_POST['address'];
   $joined = $_POST['joined_date'];
   $stmt = $pdo->prepare('INSERT INTO employees (name,position,email,phone,address,joined_date) VALUES (?,?,?,?,?,?)');
   $stmt->execute([$name, $position, $email, $phone, $address, $joined]);
   header('Location:' . $base . 'public/employees/employees.php');
   exit;
}
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>


<h1 class="text-2xl mb-4">Add Employee</h1>
<form method="post" class="bg-gray-800 p-4 rounded">
   <label>Name</label><input name="name" required class="w-full p-2 rounded bg-gray-700 mb-2">
   <label>Position</label><input name="position" class="w-full p-2 rounded bg-gray-700 mb-2">
   <label>Email</label><input name="email" class="w-full p-2 rounded bg-gray-700 mb-2">
   <label>Phone</label><input name="phone" class="w-full p-2 rounded bg-gray-700 mb-2">
   <label>Address</label><input name="address" class="w-full p-2 rounded bg-gray-700 mb-2">
   <label>Joined Date</label><input name="joined_date" type="date" class="w-full p-2 rounded bg-gray-700 mb-3">
   <button class="bg-blue-700 px-3 py-2 rounded">Save</button>
</form>


<?php require '../../src/layout/footer.php'; ?>