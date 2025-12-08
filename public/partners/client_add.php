<?php
require '../../src/config.php';
require '../../src/helpers.php';
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
require_login();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $stmt = $pdo->prepare('INSERT INTO clients (company_name, contact_person, email, phone, contract_start, contract_duration_months, targets, segment_focus) VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
    $stmt->execute([
        $_POST['company_name'],
        $_POST['contact_person'],
        $_POST['email'],
        $_POST['phone'],
        $_POST['contract_start'],
        $_POST['contract_duration_months'],
        $_POST['targets'],
        $_POST['segment_focus']
    ]);
    header('Location:' . $base . 'public/partners/clients.php');
    exit;
}
?>

<h1 class="text-2xl mb-4">Add Client</h1>
<form method="post" class="bg-gray-800 p-4 rounded space-y-3 text-gray-200">
    <input name="company_name" placeholder="Company Name" class="w-full p-2 rounded bg-gray-700" required>
    <input name="contact_person" placeholder="Contact Person" class="w-full p-2 rounded bg-gray-700">
    <input name="email" placeholder="Email" type="email" class="w-full p-2 rounded bg-gray-700">
    <input name="phone" placeholder="Phone" class="w-full p-2 rounded bg-gray-700">
    <input name="contract_start" type="date" placeholder="Contract Start" class="w-full p-2 rounded bg-gray-700">
    <input name="contract_duration_months" type="number" placeholder="Duration (months)" class="w-full p-2 rounded bg-gray-700">
    <input name="targets" placeholder="Targets (comma separated)" class="w-full p-2 rounded bg-gray-700">
    <input name="segment_focus" placeholder="Segment Focus" class="w-full p-2 rounded bg-gray-700">
    <button type="submit" class="bg-blue-700 px-3 py-2 rounded">Add Client</button>
</form>

<?php require '../../src/layout/footer.php'; ?>
