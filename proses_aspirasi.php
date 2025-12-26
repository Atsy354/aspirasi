<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['username'])) {
    header('Location: login.php');
    exit;
}
if ($_SESSION['role'] !== 'mahasiswa') {
    header('Location: admin.php?page=dashboard&msg=fail');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nama = trim($_POST['nama'] ?? '');
    $nim = trim($_POST['nim'] ?? '');
    $jurusan = trim($_POST['jurusan'] ?? '');
    $kategori = $_POST['kategori'] ?? 'Lainnya';
    $isi = trim($_POST['isi_aspirasi'] ?? '');

    if ($nama === '' || $nim === '' || $isi === '') {
        header('Location: admin.php?page=dashboard&msg=fail');
        exit;
    }

    $sql = "INSERT INTO aspirasi (nama,nim,jurusan,kategori,isi_aspirasi) VALUES (?,?,?,?,?)";
    $stmt = $koneksi->prepare($sql);
    $stmt->bind_param('sssss', $nama, $nim, $jurusan, $kategori, $isi);

    if ($stmt->execute()) {
        header('Location: admin.php?page=dashboard&msg=success');
    } else {
        header('Location: admin.php?page=dashboard&msg=fail');
    }
    exit;
}
header('Location: admin.php?page=dashboard');
