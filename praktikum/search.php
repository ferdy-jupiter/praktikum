<?php
include('connection.php');

$keyword = isset($_GET['keyword']) ? $_GET['keyword'] : '';

$query = mysqli_query($connect, "SELECT * FROM mahasiswa 
WHERE nama LIKE '%$keyword%' OR nim LIKE '%$keyword%'");

$results = mysqli_fetch_all($query, MYSQLI_ASSOC);
?>

<html>
<body>

<h2>Data Mahasiswa</h2>

<a href="add.php">+ Tambah Data</a>

<form action="search.php" method="GET">
    <input type="text" name="keyword" placeholder="Cari nama / NIM..." 
    value="<?php echo $keyword ?>"/>
    <button type="submit">Search</button>
</form>

<br>

<table border="1" cellpadding="10" cellspacing="0">
<tr>
    <th>ID</th>
    <th>Nama</th>
    <th>NIM</th>
    <th>Jurusan</th>
    <th>Tanggal Lahir</th>
    <th>Jenis Kelamin</th>
    <th>Aksi</th>
</tr>

<?php foreach($results as $result) : ?>
<tr>
    <td><?php echo $result['id']?></td>
    <td><?php echo $result['nama']?></td>
    <td><?php echo $result['nim']?></td>
    <td><?php echo $result['jurusan']?></td>
    <td><?php echo $result['tanggal_lahir']?></td>
    <td><?php echo $result['jenis_kelamin']?></td>
    <td>
        <a href="edit.php?id=<?php echo $result['id']?>">Edit</a> |
        <a href="delete.php?id=<?php echo $result['id']?>" 
        onclick="return confirm('Yakin hapus?')">Hapus</a>
    </td>
</tr>
<?php endforeach ?>

</table>

</body>
</html>