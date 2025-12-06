<?php
require '../src/config.php';

// =========================
// API Mode untuk Client Progress
// =========================
if (isset($_GET['ajax']) && $_GET['ajax'] === "client_progress") {

    $clientID = $_GET['id'] ?? 0;

    $stmt = $pdo->prepare("SELECT month_index, progress_percent 
                           FROM client_progress 
                           WHERE client_id = ? ORDER BY month_index");
    $stmt->execute([$clientID]);

    $labels = [];
    $values = [];

    foreach ($stmt->fetchAll() as $row) {
        $labels[] = "Month " . $row['month_index'];
        $values[] = (int)$row['progress_percent'];
    }

    echo json_encode([
        "labels" => $labels,
        "data" => $values
    ]);
    exit;
}

// =========================
// DASHBOARD NORMAL
// =========================

require '../src/helpers.php';
require '../src/layout/header.php';
require '../src/layout/sidebar.php';
require_login();

// Summary Data
$totalProducts = $pdo->query("SELECT COUNT(*) FROM products")->fetchColumn();
$totalTransactions = $pdo->query("SELECT COUNT(*) FROM transaction_logs")->fetchColumn();
$totalIncome = $pdo->query("SELECT IFNULL(SUM(amount),0) FROM transaction_logs WHERE type='in'")->fetchColumn();
$totalExpenses = $pdo->query("SELECT IFNULL(SUM(amount),0) FROM transaction_logs WHERE type='out'")->fetchColumn();
$totalClients = $pdo->query("SELECT COUNT(*) FROM clients")->fetchColumn();
$totalEmployees = $pdo->query("SELECT COUNT(*) FROM employees")->fetchColumn();

// Grafik Data
$incomeMonthly = $pdo->query("SELECT MONTH(tx_date), SUM(amount) FROM transaction_logs WHERE type='in' GROUP BY MONTH(tx_date)")->fetchAll(PDO::FETCH_KEY_PAIR);
$expenseMonthly = $pdo->query("SELECT MONTH(tx_date), SUM(amount) FROM transaction_logs WHERE type='out' GROUP BY MONTH(tx_date)")->fetchAll(PDO::FETCH_KEY_PAIR);
$clientByMonth = $pdo->query("SELECT MONTH(created_at), COUNT(*) FROM clients GROUP BY MONTH(created_at)")->fetchAll(PDO::FETCH_KEY_PAIR);

// Data client pertama (default grafik awal)
$firstClient = $pdo->query("SELECT id FROM clients ORDER BY id ASC LIMIT 1")->fetchColumn();
$clientProgressLabels = [];
$clientProgressData = [];

if ($firstClient) {
    $prog = $pdo->prepare("SELECT month_index, progress_percent FROM client_progress WHERE client_id = ? ORDER BY month_index");
    $prog->execute([$firstClient]);

    foreach ($prog->fetchAll() as $p) {
        $clientProgressLabels[] = "Month " . $p['month_index'];
        $clientProgressData[] = (int)$p['progress_percent'];
    }
}

// Attendance mingguan
$attendance = $pdo->query("
    SELECT ((DAYOFWEEK(date)+5) % 7) AS hari, COUNT(*) 
    FROM client_attendance 
    GROUP BY hari 
    ORDER BY hari ASC
")->fetchAll(PDO::FETCH_KEY_PAIR);

$dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
$attendanceLabels = array_map(fn($i) => $dayNames[$i], array_keys($attendance));
$attendanceData = array_values($attendance);

// Transaksi mingguan
$weeklyTx = $pdo->query("
    SELECT WEEK(tx_date, 3) AS w, COUNT(*) 
    FROM transaction_logs 
    GROUP BY w 
    ORDER BY w ASC
")->fetchAll(PDO::FETCH_KEY_PAIR);

$weeklyTxLabels = array_map(fn($x) => "Sunday " . $x, array_keys($weeklyTx));
$weeklyTxData = array_values($weeklyTx);

// Daftar client untuk dropdown
$allClients = $pdo->query("SELECT id, company_name FROM clients ORDER BY id ASC")->fetchAll();
?>

<!-- ========================= -->
<!-- DASHBOARD UI -->
<!-- ========================= -->

<!-- === HEADER DASHBOARD === -->
<h1 class="text-3xl font-semibold mb-6">Dashboard</h1>


<!-- === OVERVIEW SECTION === -->
<h2 class="text-2xl font-semibold mb-3 text-blue-300">Overview</h2>

<div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-4">
    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Income</p>
        <h3 class="text-xl font-bold text-blue-300">
            Rp <?= number_format($totalIncome) ?>
        </h3>
    </div>

    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Expenses</p>
        <h3 class="text-xl font-bold text-red-400">
            Rp <?= number_format($totalExpenses) ?>
        </h3>
    </div>

    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Number of Clients</p>
        <h3 class="text-xl font-bold text-green-300">
            <?= e($totalClients) ?>
        </h3>
    </div>
</div>


<div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Total Products</p>
        <h3 class="text-2xl font-bold text-blue-300">
            <?= e($totalProducts) ?>
        </h3>
    </div>

    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Total Transactions</p>
        <h3 class="text-2xl font-bold text-blue-300">
            <?= e($totalTransactions) ?>
        </h3>
    </div>

    <div class="p-4 bg-gray-800 rounded shadow">
        <p class="text-sm text-gray-400">Number of Employees</p>
        <h3 class="text-xl font-bold text-green-300">
            <?= e($totalEmployees) ?>
        </h3>
    </div>
</div>



<!-- === ANALYTICS SECTION === -->
<h2 class="text-2xl font-semibold mb-3 text-red-400">Grafik Analytics</h2>

<div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
    <div class="bg-gray-800 p-6 rounded shadow">
        <h2 class="text-lg font-semibold mb-3">Monthly Income & Expense Chart</h2>
        <canvas id="incomeExpenseChart"></canvas>
    </div>

    <div class="bg-gray-800 p-6 rounded shadow">
        <h2 class="text-lg font-semibold mb-3">Client Growth Per Month</h2>
        <canvas id="clientChart"></canvas>
    </div>
</div>


<!-- === ADVANCED CHARTS SECTION === -->
<div class="grid grid-cols-1 md:grid-cols-8 gap-6 mb-6">

    <!-- Produk & Transaksi -->
    <div class="bg-gray-800 p-6 rounded shadow col-span-3">
        <h2 class="text-lg font-semibold mb-3">Product & Transaction Statistics</h2>
        <canvas id="productTransactionChart"></canvas>
    </div>

    <!-- Client Progress -->
    <div class="bg-gray-800 p-6 rounded shadow col-span-5">
        <div class="flex justify-between items-center mb-3">
            <h2 class="text-lg font-semibold">Clients Progress</h2>

            <select id="clientSelector" class="bg-gray-700 text-white px-2 py-1 rounded">
                <?php foreach ($allClients as $c): ?>
                    <option value="<?= $c['id'] ?>">
                        <?= htmlspecialchars($c['company_name']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <canvas id="clientProgressChart"></canvas>
    </div>

    <!-- Attendance -->
    <div class="bg-gray-800 p-6 rounded shadow col-span-4">
        <h2 class="text-lg font-semibold mb-3">Weekly Attendance</h2>
        <canvas id="attendanceChart"></canvas>
    </div>

    <!-- Weekly Transactions -->
    <div class="bg-gray-800 p-6 rounded shadow col-span-4">
        <h2 class="text-lg font-semibold mb-3">Weekly Transactions</h2>
        <canvas id="weeklyTxChart"></canvas>
    </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
/* ============================
   CLIENT PROGRESS (Dynamic)
============================= */

let ctxCP = document.getElementById('clientProgressChart').getContext('2d');

let clientChart = new Chart(ctxCP, {
    type: 'line',
    data: {
        labels: <?= json_encode($clientProgressLabels) ?>,
        datasets: [{
            label: 'Progress %',
            data: <?= json_encode($clientProgressData) ?>,
            borderWidth: 2
        }]
    }
});

// Change client dropdown
document.getElementById("clientSelector").addEventListener("change", function () {
    let id = this.value;

    fetch("dashboard.php?ajax=client_progress&id=" + id)
        .then(res => res.json())
        .then(res => {
            clientChart.data.labels = res.labels;
            clientChart.data.datasets[0].data = res.data;
            clientChart.update();
        });
});

/* ============================
   CHART LAINNYA
============================= */

// grafik Income & Expenses
new Chart(document.getElementById('incomeExpenseChart'), {
    type: 'line',
    data: {
        labels: ['Jan','Feb','Mar','Apr','Mei','Jun','Jul','Agu','Sep','Okt','Nov','Des'],
        datasets: [
            { label: 'Income', data: <?= json_encode(array_values($incomeMonthly)) ?> },
            { label: 'Expences', data: <?= json_encode(array_values($expenseMonthly)) ?> },
        ]
    }
});

// grafik Client Growth (pertumbuhan perbulan)
new Chart(document.getElementById('clientChart'), {
    type: 'bar',
    data: {
        labels: ['Jan','Feb','Mar','Apr','Mei','Jun','Jul','Agu','Sep','Okt','Nov','Des'],
        datasets: [{ label: 'New Client', data: <?= json_encode(array_values($clientByMonth)) ?> }]
    }
});

// grafik Produk & Transaksi
new Chart(document.getElementById('productTransactionChart'), {
    type: 'pie',
    data: {
        labels: ['Products', 'Transactions'],
        datasets: [{
            data: [<?= $totalProducts ?>, <?= $totalTransactions ?>]
        }]
    },
    
});

// grafik Attendance mingguan
new Chart(document.getElementById('attendanceChart'), {
    type: 'bar',
    data: {
        labels: <?= json_encode($attendanceLabels) ?>,
        datasets: [{ label: 'Number of Attendees', data: <?= json_encode($attendanceData) ?> }]
    }
});

// grafik pertumbuhan transaksi mingguan
new Chart(document.getElementById('weeklyTxChart'), {
    type: 'line',
    data: {
        labels: <?= json_encode($weeklyTxLabels) ?>,
        datasets: [{ label: 'Transaction', data: <?= json_encode($weeklyTxData) ?> }]
    }
});

</script>

<?php require '../src/layout/footer.php'; ?>
