<html>
<body>

<form action="insert.php" method="post">

<label>Nama</label><br/>
<input type="text" name="nama" required/>
<br/><br/>

<label>NIM</label><br/>
<input type="text" name="nim" required/>
<br/><br/>

<label>Jurusan</label><br/>
<input type="text" name="jurusan" required/>
<br/><br/>

<label>Tanggal Lahir</label><br/>
<input type="date" name="tanggal_lahir" required/>
<br/><br/>

<label>Jenis Kelamin</label><br/>
<select name="jenis_kelamin" required>
    <option value="">-- Pilih --</option>
    <option value="Laki-laki">Laki-laki</option>
    <option value="Perempuan">Perempuan</option>
</select>
<br/><br/>

<button type="submit">Tambah</button>

</form>

</body>
</html>