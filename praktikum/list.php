<?php
include ('connection.php');

$query = mysqli_query($connect, "SELECT * FROM mahasiswa");
$results = mysqli_fetch_all($query, MYSQLI_ASSOC);
?>
    <html>
    <body>
        <a href="add.php">Tambah Data</a>
    <br/><br/>

    <form action="search.php" method="GET">
    <input type="text" name="keyword" placeholder="Keyword .." />
    <button type="submit">Search</button>
    </form>

    <h2>Data Mahasiswa</h2>

    <table border="1">
    <tr>
    <th>ID</th>
    <th>Nama</th>
    <th>NIM</th>
    <th>Jurusan</th>
    <th>Tanggal Lahir</th>
    <th>Jenis Kelamin</th>
    <th>Pilihan</th>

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
        <a href="edit.php?id=<?php echo $result['id']?>">Edit</a>
        <a href="delete.php?id=<?php echo $result['id']?>">Delete</a> 
    </td>
    </tr>
    <?php endforeach ?>

    </table>
    </body>
    </html>