<?php
require '../../src/config.php';
require '../../src/helpers.php';
require_login();

// === PROCESS FORM ===
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $name = trim($_POST['name']);
    $phone = trim($_POST['phone']);
    $address = trim($_POST['address']);

    // Insert data
    $stmt = $pdo->prepare("INSERT INTO customers (name, phone, address) VALUES (?, ?, ?)");
    $stmt->execute([$name, $phone, $address]);

    // Redirect FIX
    header('Location: ' . $base . 'public/store/customers.php');
    exit;
}

// === HTML SETELAH PROSES ===
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
?>

<div class="p-6">
    <h1 class="text-2xl mb-4">Add Customer</h1>

    <form method="post" class="bg-gray-800 p-4 rounded max-w-lg">

        <label class="text-sm">Name</label>
        <input type="text" name="name" required
            class="w-full p-2 rounded bg-gray-700 mb-3">

        <label class="text-sm">Phone</label>
        <input type="text" name="phone"
            class="w-full p-2 rounded bg-gray-700 mb-3">

        <label class="text-sm">Address</label>
        <textarea name="address"
            class="w-full p-2 rounded bg-gray-700 mb-3"></textarea>

        <button class="bg-blue-700 px-4 py-2 rounded">
            Save
        </button>
    </form>
</div>

<?php require '../../src/layout/footer.php'; ?>
