<?php
include('connection.php'); // koneksi database

$id = $_GET['id']; // ambil id dari URL

$delete = mysqli_query($connect, "DELETE FROM mahasiswa WHERE id='$id'");

if($delete){
    header('Location: list.php'); // kembali ke halaman utama
} else {
    echo 'Delete data gagal';
}
?>