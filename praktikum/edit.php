<?php
include('connection.php');

$id = $_GET['id'];

$query = mysqli_query($connect, "SELECT * FROM mahasiswa WHERE id='$id' LIMIT 1");
$result = mysqli_fetch_assoc($query);
?>

<html>
<body>

<h2>Edit Data Mahasiswa</h2>

<form action="update.php" method="post">

<input type="hidden" name="id" value="<?php echo $result['id']?>">

<label>Nama</label><br/>
<input type="text" name="nama" value="<?php echo $result['nama']?>" required/>
<br/><br/>

<label>NIM</label><br/>
<input type="text" name="nim" value="<?php echo $result['nim']?>" required/>
<br/><br/>

<label>Jurusan</label><br/>
<input type="text" name="jurusan" value="<?php echo $result['jurusan']?>" required/>
<br/><br/>

<label>Tanggal Lahir</label><br/>
<input type="date" name="tanggal_lahir" value="<?php echo $result['tanggal_lahir']?>" required/>
<br/><br/>

<label>Jenis Kelamin</label><br/>
<select name="jenis_kelamin" required>
    <option value="Laki-laki" <?php if($result['jenis_kelamin']=='Laki-laki') echo 'selected'; ?>>Laki-laki</option>
    <option value="Perempuan" <?php if($result['jenis_kelamin']=='Perempuan') echo 'selected'; ?>>Perempuan</option>
</select>
<br/><br/>

<button type="submit">Update</button>

</form>

</body>
</html>