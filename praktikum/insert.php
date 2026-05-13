<?php
include('connection.php');

// ambil data dari form
$nama = $_POST['nama'];
$nim = $_POST['nim'];
$jurusan = $_POST['jurusan'];
$tanggal_lahir = $_POST['tanggal_lahir'];
$jenis_kelamin = $_POST['jenis_kelamin'];

// query insert ke tabel mahasiswa
$insert = mysqli_query($connect, "INSERT INTO mahasiswa 
(nama, nim, jurusan, tanggal_lahir, jenis_kelamin) 
VALUES ('$nama','$nim','$jurusan','$tanggal_lahir','$jenis_kelamin')");

if($insert){
    header('Location: list.php'); // kembali ke list mahasiswa
} else {
    echo 'Input data gagal';
}
?>