<?php
include('connection.php'); // koneksi database

$id = $_POST['id'];
$nama = $_POST['nama'];
$nim = $_POST['nim'];
$jurusan = $_POST['jurusan'];
$tanggal_lahir = $_POST['tanggal_lahir'];
$jenis_kelamin = $_POST['jenis_kelamin'];

$update = mysqli_query($connect, "UPDATE mahasiswa SET 
nama='$nama',
nim='$nim',
jurusan='$jurusan',
tanggal_lahir='$tanggal_lahir',
jenis_kelamin='$jenis_kelamin'
WHERE id='$id'");

if($update){
    header('Location: list.php'); // kembali ke halaman utama
} else {
    echo 'Update data gagal';
}
?>