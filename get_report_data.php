<?php
include __DIR__ . '/koneksi.php'; // 🔹 pastikan koneksi database dimuat
header('Content-Type: application/json');

// Pastikan koneksi valid
if (!isset($koneksi) || !$koneksi) {
    echo json_encode(['error' => 'Koneksi ke database gagal']);
    exit;
}




// get_report_data.php
header('Content-Type: application/json; charset=utf-8');
session_start();
include 'koneksi.php';

if (!isset($_SESSION['username'])) {
    echo json_encode(['success' => false, 'message' => 'Unauthorized']);
    exit;
}

$month = isset($_GET['month']) ? (int)$_GET['month'] : (int)date('n');
$year  = isset($_GET['year'])  ? (int)$_GET['year']  : (int)date('Y');

// validasi
if ($month < 1 || $month > 12) $month = (int)date('n');
if ($year < 2000 || $year > (int)date('Y') + 1) $year = (int)date('Y');

// pastikan MySQL pakai zona waktu lokal (WIB)
$koneksi->query("SET time_zone = '+07:00'");

// =====================
// 1️⃣ Statistik kategori
// =====================
$sql = "
    SELECT kategori, COUNT(*) AS total
    FROM aspirasi
    WHERE MONTH(tanggal) = ? AND YEAR(tanggal) = ?
    GROUP BY kategori
    ORDER BY total DESC
";
$stmt = $koneksi->prepare($sql);
$stmt->bind_param('ii', $month, $year);
$stmt->execute();
$res = $stmt->get_result();

$categories = [];
$total_all = 0;
while ($row = $res->fetch_assoc()) {
    $rowTotal = (int)$row['total'];
    $categories[] = [
        'kategori' => $row['kategori'],
        'total' => $rowTotal
    ];
    $total_all += $rowTotal;
}

// =====================
// 2️⃣ Statistik status
// =====================
$sql2 = "
    SELECT status, COUNT(*) AS total
    FROM aspirasi
    WHERE MONTH(tanggal) = ? AND YEAR(tanggal) = ?
    GROUP BY status
    ORDER BY FIELD(status, 'Menunggu', 'Diproses', 'Selesai')
";
$stmt2 = $koneksi->prepare($sql2);
$stmt2->bind_param('ii', $month, $year);
$stmt2->execute();
$res2 = $stmt2->get_result();

$statusData = [];
$totalStatus = 0;
while ($row = $res2->fetch_assoc()) {
    $totalStatus += (int)$row['total'];
    $statusData[] = [
        'status' => $row['status'],
        'total' => (int)$row['total']
    ];
}

// hitung persen kategori
foreach ($categories as &$c) {
    $c['percent'] = $total_all > 0 ? ($c['total'] / $total_all) * 100 : 0;
}
unset($c);

// hitung persen status
foreach ($statusData as &$s) {
    $s['percent'] = $totalStatus > 0 ? ($s['total'] / $totalStatus) * 100 : 0;
}
unset($s);

echo json_encode([
    'success' => true,
    'month' => $month,
    'year' => $year,
    'total' => $total_all,
    'categories' => $categories,
    'statusSummary' => $statusData
]);
?>

