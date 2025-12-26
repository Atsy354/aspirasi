<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['username']) || $_SESSION['role'] !== 'admin') {
    header('Location: login.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id = (int)($_POST['id'] ?? 0);
    $status = $_POST['status'] ?? 'Menunggu';
    $allowed = ['Menunggu','Diproses','Selesai'];
    if ($id > 0 && in_array($status, $allowed)) {
        $sql = "UPDATE aspirasi SET status = ? WHERE id = ?";
        $stmt = $koneksi->prepare($sql);
        $stmt->bind_param('si', $status, $id);
        if ($stmt->execute()) {
            header('Location: admin.php?page=article&msg=success');
            exit;
        }
    }
}
header('Location: admin.php?page=article&msg=fail');
exit;
