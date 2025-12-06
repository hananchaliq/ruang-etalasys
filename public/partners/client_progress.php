<?php
require '../../src/config.php';
require '../../src/helpers.php';
require '../../src/layout/header.php';
require '../../src/layout/sidebar.php';
require_login();

// Ambil semua client
$clients = $pdo->query('SELECT * FROM clients ORDER BY id ASC')->fetchAll();

// Default: client pertama
$client_id = $_GET['client_id'] ?? ($clients[0]['id'] ?? null);

$chartLabels = [];
$chartData = [];
$clientInfo = null;

if ($client_id) {
   // Ambil progress
   $prog = $pdo->prepare('SELECT month_index, progress_percent FROM client_progress WHERE client_id=? ORDER BY month_index ASC');
   $prog->execute([$client_id]);
   $rows = $prog->fetchAll();

   foreach ($rows as $r) {
      $chartLabels[] = 'Month ' . $r['month_index'];
      $chartData[] = (int)$r['progress_percent'];
   }

   // Ambil info client
   $stmt = $pdo->prepare('SELECT * FROM clients WHERE id = ?');
   $stmt->execute([$client_id]);
   $clientInfo = $stmt->fetch();
}
?>

<h1 class="text-2xl mb-6">Client Progress</h1>

<!-- Select Client -->
<div class="mb-4 flex items-center gap-3">
   <label class="text-gray-300">Pilih Client:</label>
   <select name="client_id" onchange="window.location='?client_id=' + this.value" class="p-2 bg-gray-700 rounded border border-gray-600">
      <?php foreach ($clients as $c): ?>
         <option value="<?= $c['id'] ?>" <?= $client_id == $c['id'] ? 'selected' : '' ?>>
            <?= e($c['company_name']) ?>
         </option>
      <?php endforeach; ?>
   </select>
</div>

<div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

   <!-- Chart Box -->
   <div class="lg:col-span-2 bg-gray-800 p-6 rounded shadow">
      <h2 class="text-lg font-semibold mb-3">Progress Bulanan</h2>
      <canvas id="clientChart" height="120"></canvas>
   </div>

   <!-- Biodata Client -->
   <?php if ($clientInfo): ?>
   <div class="bg-gray-800 p-6 rounded shadow text-gray-200">
      <h2 class="text-xl font-semibold mb-2 border-b border-gray-700 pb-2">Profil Client</h2>
      <p><strong>Company:</strong> <?= e($clientInfo['company_name']) ?></p>
      <p><strong>Contact:</strong> <?= e($clientInfo['contact_person'] ?? '-') ?></p>
      <p><strong>Email:</strong> <?= e($clientInfo['email'] ?? '-') ?></p>
      <p><strong>Phone:</strong> <?= e($clientInfo['phone'] ?? '-') ?></p>

      <h3 class="text-lg font-semibold mt-4 border-b border-gray-700 pb-2">Kerjasama</h3>
      <p><strong>Durasi:</strong> <?= e($clientInfo['contract_duration_months'] ?? '-') ?> bulan</p>
      <p><strong>Target:</strong> <?= e($clientInfo['targets'] ?? '-') ?></p>
      <p><strong>Segment:</strong> <?= e($clientInfo['segment_focus'] ?? '-') ?></p>
   </div>
   <?php endif; ?>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
   const ctx = document.getElementById('clientChart').getContext('2d');
   new Chart(ctx, {
      type: 'line',
      data: {
         labels: <?= json_encode($chartLabels) ?>,
         datasets: [{
            label: 'Progress %',
            data: <?= json_encode($chartData) ?>,
            borderWidth: 3,
            borderColor: '#3B82F6',
            tension: 0.3,
            pointRadius: 4,
            pointHoverRadius: 6
         }]
      },
      options: {
         scales: {
            y: {
               beginAtZero: true,
               max: 100,
               grid: { color: '#374151' },
               ticks: { color: '#cbd5e1' }
            },
            x: {
               grid: { color: '#1f2937' },
               ticks: { color: '#cbd5e1' }
            }
         },
         plugins: {
            legend: { labels: { color: '#e5e7eb' } }
         }
      }
   });
</script>

<?php require '../../src/layout/footer.php'; ?>