<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tambah Tugas</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f4f7fc;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    width:100%;
    max-width:600px;
    padding:20px;
}

.card{
    background:white;
    border-radius:20px;
    padding:30px;
    box-shadow:0 8px 25px rgba(0,0,0,0.08);
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#1e293b;
}

.form-group{
    margin-bottom:18px;
}

label{
    display:block;
    margin-bottom:8px;
    font-weight:600;
    color:#475569;
}

input,
select,
textarea { /* Menambahkan textarea agar styling-nya sama dengan input */
    width:100%;
    padding:12px;
    border:1px solid #dbe2ea;
    border-radius:12px;
    font-size:14px;
    font-family:'Segoe UI',sans-serif;
}

input:focus,
select:focus,
textarea:focus { /* Menambahkan efek focus untuk textarea */
    outline:none;
    border-color:#4f46e5;
}

.btn{
    width:100%;
    padding:14px;
    background:#4f46e5;
    color:white;
    border:none;
    border-radius:12px;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    background:#4338ca;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#64748b;
}

</style>

</head>
<body>

<div class="container">

    <div class="card">

        <h2>📚 Tambah Tugas</h2>

       <form action="TugasServlet" method="post">

    <div class="form-group">
        <label>Judul Tugas</label>
        <input type="text"
               name="judul"
               placeholder="Masukkan judul tugas"
               required>
    </div>

    <div class="form-group">
        <label>Penjelasan Tugas</label>
        <textarea name="deskripsi" 
                  rows="4" 
                  placeholder="Masukkan rincian atau penjelasan tugas dari dosen..." 
                  required></textarea>
    </div>

    <div class="form-group">
        <label>Mata Kuliah</label>
        <input type="text"
               name="matkul"
               placeholder="Masukkan nama mata kuliah"
               required>
    </div>

    <div class="form-group">
        <label>Deadline</label>
        <input type="date"
               name="deadline"
               required>
    </div>

    <div class="form-group">
        <label>Prioritas</label>
        <select name="prioritas">

            <option value="Rendah">
                Rendah
            </option>

            <option value="Sedang">
                Sedang
            </option>

            <option value="Tinggi">
                Tinggi
            </option>

        </select>
    </div>

    <button type="submit" class="btn">
        Simpan Tugas
    </button>

</form>

        <a href="dashboard.jsp" class="back-btn">
            ← Kembali ke Dashboard
        </a>

    </div>

</div>

</body>
</html>