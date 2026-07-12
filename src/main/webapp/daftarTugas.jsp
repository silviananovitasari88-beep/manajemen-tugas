<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.Tugas" %>
<%@ page import="dao.TugasDAO" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) { response.sendRedirect("index.jsp"); return; }

    String namaUser = (String) session.getAttribute("nama");
    String inisial = "U";
    if(namaUser != null){
        String[] kata = namaUser.split(" ");
        if(kata.length >= 2){
            inisial = kata[0].substring(0,1).toUpperCase() + kata[1].substring(0,1).toUpperCase();
        } else {
            inisial = kata[0].substring(0,1).toUpperCase();
        }
    }

    TugasDAO dao = new TugasDAO();
    List<Tugas> daftarTugas = dao.getAllTugasByUser(userId); // ambil SEMUA termasuk arsip
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Semua Tugas</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #f1f3f8; display: flex; min-height: 100vh; }

    .sidebar { width: 200px; background: #fff; border-right: 1px solid #e2e8f0; padding: 20px 14px; display: flex; flex-direction: column; gap: 4px; position: fixed; height: 100vh; }
    .avatar { width: 36px; height: 36px; border-radius: 50%; background: #EEEDFE; color: #534AB7; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 13px; }
    .user-info { display: flex; align-items: center; gap: 8px; margin-bottom: 16px; padding-bottom: 14px; border-bottom: 1px solid #e2e8f0; }
    .nav-item { display: flex; align-items: center; gap: 8px; padding: 9px 12px; border-radius: 8px; font-size: 13px; color: #64748b; text-decoration: none; }
    .nav-item:hover { background: #f1f3f8; }
    .nav-item.active { background: #f1f3f8; color: #1e293b; font-weight: bold; border: 1px solid #e2e8f0; }

    .main { margin-left: 200px; padding: 24px; flex: 1; }
    .card { background: #fff; border-radius: 10px; padding: 20px; border: 1px solid #e2e8f0; }
    .card-title { font-size: 16px; font-weight: bold; color: #1e293b; margin-bottom: 16px; }

    table { width: 100%; border-collapse: collapse; }
    th { text-align: left; font-size: 12px; color: #64748b; padding: 10px; background: #f8fafc; border-bottom: 2px solid #e2e8f0; }
    td { padding: 12px 10px; font-size: 13px; color: #1e293b; border-bottom: 1px solid #f1f3f8; vertical-align: middle; }

    .matkul-badge { display: inline-block; font-size: 11px; font-weight: bold; padding: 3px 10px; border-radius: 10px; background: #EEEDFE; color: #3C3489; }
    .pill { display: inline-block; font-size: 11px; font-weight: bold; padding: 2px 10px; border-radius: 10px; text-transform: capitalize; }
    .tinggi, .urgent { background: #FCEBEB; color: #A32D2D; }
    .sedang, .normal { background: #FAEEDA; color: #633806; }
    .rendah { background: #E6F1FB; color: #0C447C; }

    .status-selesai { background: #E6F4EC; color: #0F6E56; font-size: 11px; font-weight: bold; padding: 2px 10px; border-radius: 10px; }
    .status-belum { background: #FFF4E5; color: #854F0B; font-size: 11px; font-weight: bold; padding: 2px 10px; border-radius: 10px; }
    .status-arsip { background: #F1F3F8; color: #64748b; font-size: 11px; font-weight: bold; padding: 2px 10px; border-radius: 10px; }
  </style>
</head>
<body>

<div class="sidebar">
  <div class="user-info">
    <div class="avatar"><%= inisial %></div>
    <div>
      <div style="font-size:13px;font-weight:bold;color:#1e293b"><%= namaUser %></div>
      <div style="font-size:11px;color:#64748b">Manajemen Tugas</div>
    </div>
  </div>
  <a href="dashboard.jsp" class="nav-item">&#127968; Dashboard</a>
  <a href="daftarTugas.jsp" class="nav-item active">&#128203; Semua tugas</a>
  <a href="tambahTugas.jsp" class="nav-item">&#43; Tambah tugas</a>
  <a href="statistik.jsp" class="nav-item">&#128202; Statistik</a>
  <div style="flex:1"></div>
  <a href="index.jsp" class="nav-item" style="color:#A32D2D">&#128682; Keluar</a>
</div>

<div class="main">
  <div class="card">
    <div class="card-title">📋 Riwayat Semua Tugas</div>
    <table>
      <thead>
        <tr>
          <th>Judul</th>
          <th>Deskripsi</th>
          <th>Mata Kuliah</th>
          <th>Deadline</th>
          <th>Prioritas</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        <% if(daftarTugas == null || daftarTugas.isEmpty()) { %>
        <tr>
          <td colspan="6" style="text-align:center;color:#94a3b8;padding:40px 0;font-style:italic;">
            📭 Belum ada tugas sama sekali.
          </td>
        </tr>
        <% } else { for(Tugas t : daftarTugas) { %>
        <tr>
          <td><strong><%= t.getJudul() %></strong></td>
          <td><%= t.getDeskripsi() %></td>
          <td><span class="matkul-badge"><%= t.getMatkul() %></span></td>
          <td><%= t.getDeadline() %></td>
          <td><span class="pill <%= t.getPrioritas().toLowerCase() %>"><%= t.getPrioritas() %></span></td>
          <td>
            <% if("selesai".equals(t.getStatus())) { %>
              <span class="status-selesai">✓ Selesai</span>
            <% } else if("arsip".equals(t.getStatus())) { %>
              <span class="status-arsip">🗄 Diarsipkan</span>
            <% } else { %>
              <span class="status-belum">⏳ Belum selesai</span>
            <% } %>
          </td>
        </tr>
        <% } } %>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>