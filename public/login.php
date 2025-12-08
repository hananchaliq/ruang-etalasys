<?php
require __DIR__ . '/../src/config.php';
require __DIR__ . '/../src/helpers.php';

$error = null;
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
   $username = $_POST['username'] ?? '';
   $password = $_POST['password'] ?? '';
   $stmt = $pdo->prepare('SELECT * FROM users WHERE username = ?');
   $stmt->execute([$username]);
   $user = $stmt->fetch();
   if ($user && password_verify($password, $user['password'])) {
      $_SESSION['user_id'] = $user['id'];
      $_SESSION['user_name'] = $user['name'];
      header('Location:' . $base . 'public/dashboard.php');
      exit;
   } else {
      $error = 'Username or password incorrect';
   }
}
?>
<!doctype html>
<html class="dark">

<head>
   <meta charset="utf-8">
   <meta name="viewport" content="width=device-width,initial-scale=1">
   <title>Login - Ruang Etalasys</title>
   <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
</head>

<body class="bg-gray-900 text-gray-100 flex items-center justify-center min-h-screen">
   <div class="w-full max-w-md bg-gray-800 shadow-lg rounded p-6">
      <div class="text-center mb-4">
         <img src="<?= $base ?>public/assets/img/logo1.png" class="mx-auto w-16 h-16 mb-2 rounded">
         <h2 class="text-2xl font-bold">Ruang Etalasys</h2>
      </div>
      <?php if ($error): ?>
         <div class="bg-red-600 text-white p-2 rounded mb-3"><?= e($error) ?></div><?php endif; ?>
      <form method="post">
         <label class="text-sm">Username</label>
         <input name="username" required class="w-full p-2 rounded bg-gray-700 border border-gray-600 mb-3">
         <label class="text-sm">Password</label>
         <input name="password" type="password" required
            class="w-full p-2 rounded bg-gray-700 border border-gray-600 mb-4">
         <button class="w-full bg-blue-700 py-2 rounded hover:bg-blue-800">Login</button>
      </form>
   </div>
</body>

</html>