<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register - Manajemen Tugas</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #f1f3f8; display: flex; justify-content: center; align-items: center; height: 100vh; }
    .card { background: #fff; padding: 36px 32px; border-radius: 12px; border: 1px solid #e2e8f0; width: 360px; }
    h2 { font-size: 22px; color: #1e293b; margin-bottom: 6px; }
    p { font-size: 13px; color: #64748b; margin-bottom: 24px; }
    label { font-size: 13px; font-weight: bold; color: #475569; display: block; margin-bottom: 5px; }
    input { width: 100%; padding: 9px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; margin-bottom: 16px; }
    input:focus { outline: none; border-color: #7F77DD; }
    button { width: 100%; background: #7F77DD; color: #fff; border: none; padding: 10px; border-radius: 8px; font-size: 14px; font-weight: bold; cursor: pointer; }
    button:hover { background: #534AB7; }
    .link { text-align: center; font-size: 13px; color: #64748b; margin-top: 14px; }
    .link a { color: #7F77DD; text-decoration: none; font-weight: bold; }
  </style>
</head>
<body>
  <div class="card">
    <h2>Buat akun baru</h2>
    <p>Daftar untuk mulai kelola tugas kuliahmu</p>
    <form action="registerServlet" method="post">

    <input type="hidden"
           name="action"
           value="register">

    <input type="text"
           name="nama"
           placeholder="Nama">

    <input type="text"
           name="username"
           placeholder="Username">

    <input type="password"
           name="password"
           placeholder="Password">

    <button type="submit">
        Register
    </button>

</form>
    <div class="link">Sudah punya akun? <a href="login.jsp">Login di sini</a></div>
  </div>
</body>
</html>