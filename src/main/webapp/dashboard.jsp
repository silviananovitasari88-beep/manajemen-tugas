<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="model.Tugas" %>
<%@ page import="dao.TugasDAO" %>
<%

//Mengambil ID user dari session
//Jika user belum login maka diarahkan ke halaman index/login
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("index.jsp");
        return;
    }

 // Membuat objek DAO untuk mengakses database
 // Mengambil seluruh tugas milik user yang sedang login
    TugasDAO dao = new TugasDAO();
    List<Tugas> listTugas = dao.getTugasByUser(userId);

 // Menghitung total seluruh tugas yang dimiliki user
    int totalTugas = (listTugas != null) ? listTugas.size() : 0;
 // Variabel untuk menyimpan notifikasi deadline
    String notifDeadline = "";
    String tugasPalingUrgent = "";
    String matkulUrgent = "";
    String deadlineUrgentLabel = "";

 // Menyimpan progress tugas per mata kuliah
    Map<String, int[]> progressMatkul = new LinkedHashMap<>();
 // Menyimpan sisa hari terkecil untuk mencari deadline terdekat
    long minSisa = Long.MAX_VALUE;

    if(listTugas != null){
        java.time.LocalDate today = java.time.LocalDate.now();
        for(Tugas t : listTugas){
            boolean sudahSelesai = "selesai".equals(t.getStatus());
            String mk = t.getMatkul();
            if(!progressMatkul.containsKey(mk)){
                progressMatkul.put(mk, new int[]{0, 0});
            }
            progressMatkul.get(mk)[0]++;
            if(sudahSelesai) progressMatkul.get(mk)[1]++;
            try{
            	// Mengubah String deadline menjadi LocalDate
                java.time.LocalDate deadline = java.time.LocalDate.parse(t.getDeadline());
             // Menghitung selisih hari antara hari ini dan deadline
                long sisa = java.time.temporal.ChronoUnit.DAYS.between(today, deadline);
             // Jika deadline besok maka tampilkan notifikasi
                if(sisa == 1) notifDeadline += "🚨 " + t.getJudul() + " deadline besok!<br>";
                if(sisa == 3) notifDeadline += "⚠️ " + t.getJudul() + " deadline 3 hari lagi<br>";
             // Menentukan tugas dengan deadline paling dekat
                if(sisa >= 0 && sisa < minSisa){
                    minSisa = sisa;
                    tugasPalingUrgent = t.getJudul();
                    matkulUrgent = t.getMatkul();
                    if(sisa == 0) deadlineUrgentLabel = "Hari ini!";
                    else if(sisa == 1) deadlineUrgentLabel = "Besok!";
                    else deadlineUrgentLabel = sisa + " hari lagi";
                }
            }catch(Exception e){}
        }
    }

    long jumlahSelesai = listTugas.stream()
        .filter(t -> "selesai".equals(t.getStatus()))
        .count();
    int belumSelesai = (int)(totalTugas - jumlahSelesai);
 // Menghitung persentase tugas yang telah selesai
    int pctSelesai = (totalTugas > 0) ? (int)(jumlahSelesai * 100 / totalTugas) : 0;

 // Mengambil nama user dari session
    String namaUser = (String) session.getAttribute("nama");
 // Membuat inisial nama user untuk avatar
 // Contoh: Silviana Novita -> SN
    String inisial = "U";
    if(namaUser != null){
        String[] kata = namaUser.split(" ");
        if(kata.length >= 2){
            inisial = kata[0].substring(0,1).toUpperCase() + kata[1].substring(0,1).toUpperCase();
        } else {
            inisial = kata[0].substring(0,1).toUpperCase();
        }
    }
    
 // Menyimpan 7 motivasi harian
    String[] motivasi = {
    	    "Mulai dari yang bisa kamu mulai sekarang.",
    	    "Sedikit progres setiap hari lebih baik daripada menunggu sempurna.",
    	    "Kerjakan yang penting dulu, sisanya mengikuti.",
    	    "Deadline bukan musuh, tapi pengingat tujuan.",
    	    "Fokus pada satu tugas, selesaikan dengan baik.",
    	    "Konsistensi mengalahkan motivasi sesaat.",
    	    "Hari ini adalah kesempatan baru untuk berkembang."
    	};
 
 	// Mengambil hari saat ini untuk menentukan motivasi
    	int indexMotivasi = java.time.LocalDate.now().getDayOfWeek().getValue() - 1;
    	String motivasiHariIni = motivasi[indexMotivasi];
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Manajemen Tugas</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #f1f3f8; display: flex; min-height: 100vh; }

    /* SIDEBAR */
    .sidebar { width: 200px; background: #fff; border-right: 1px solid #e2e8f0; padding: 20px 14px; display: flex; flex-direction: column; gap: 4px; position: fixed; height: 100vh; }
    .avatar { width: 36px; height: 36px; border-radius: 50%; background: #EEEDFE; color: #534AB7; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 13px; }
    .user-info { display: flex; align-items: center; gap: 8px; margin-bottom: 16px; padding-bottom: 14px; border-bottom: 1px solid #e2e8f0; }
    .nav-item { display: flex; align-items: center; gap: 8px; padding: 9px 12px; border-radius: 8px; font-size: 13px; color: #64748b; text-decoration: none; }
    .nav-item:hover { background: #f1f3f8; }
    .nav-item.active { background: #f1f3f8; color: #1e293b; font-weight: bold; border: 1px solid #e2e8f0; }

    /* MAIN */
    .main { margin-left: 200px; padding: 24px; flex: 1; }
    .topbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
    .btn-tambah { background: #534AB7; color: #fff; border: none; border-radius: 8px; padding: 8px 16px; font-size: 13px; font-weight: bold; cursor: pointer; text-decoration: none; }
    .btn-tambah:hover { background: #3C3489; }

    /* STAT CARDS */
    .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; margin-bottom: 20px; }
    .stat-card { background: #fff; border-radius: 10px; padding: 14px 16px; border: 1px solid #e2e8f0; }
    .stat-card .label { font-size: 12px; color: #64748b; margin-bottom: 6px; }
    .stat-card .value { font-size: 24px; font-weight: bold; color: #1e293b; }
    .stat-card .sub { font-size: 12px; color: #64748b; margin-top: 4px; }

    /* TASK TABLE */
    .card { background: #fff; border-radius: 10px; padding: 16px 20px; border: 1px solid #e2e8f0; margin-bottom: 16px; }
    .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px; }
    .card-title { font-size: 14px; font-weight: bold; color: #1e293b; }
    table { width: 100%; border-collapse: collapse; }
    th { text-align: left; font-size: 12px; color: #64748b; padding: 8px 10px; background: #f8fafc; border-bottom: 1px solid #e2e8f0; }
    td { padding: 10px; font-size: 13px; color: #1e293b; border-bottom: 1px solid #f1f3f8; vertical-align: middle; }

    /* PRIORITY PILLS */
    .pill { display: inline-block; font-size: 11px; font-weight: bold; padding: 2px 10px; border-radius: 10px; text-transform: capitalize; }
    .urgent, .tinggi { background: #FCEBEB; color: #A32D2D; }
    .sedang, .normal { background: #FAEEDA; color: #633806; }
    .rendah { background: #E6F1FB; color: #0C447C; }

    /* MATKUL BADGES */
    .matkul-badge { display: inline-block; font-size: 11px; font-weight: bold; padding: 3px 10px; border-radius: 10px; background: #EEEDFE; color: #3C3489; }

    /* SELESAI BUTTON */
    .btn-selesai { background: transparent; border: 1px solid #e2e8f0; border-radius: 6px; padding: 4px 10px; font-size: 11px; cursor: pointer; color: #64748b; transition: all 0.2s; text-decoration: none; }
    .btn-selesai:hover { background: #EAF3DE; color: #27500A; border-color: #C0DD97; }

    /* EDIT BUTTON */
    .btn-edit-tbl { background: transparent; border: 1px solid #534AB7; color: #534AB7; border-radius: 6px; padding: 4px 10px; font-size: 11px; cursor: pointer; font-weight: bold; }
    .btn-edit-tbl:hover { background: #EEEDFE; }

    /* MOTIVASI */
    .motivasi-card { background: linear-gradient(135deg, #EEEDFE, #E6F1FB); border-radius: 10px; padding: 14px 18px; border: 1px solid #CECBF6; margin-bottom: 16px; }
    .motivasi-text { font-size: 13px; color: #3C3489; font-style: italic; }
    .motivasi-label { font-size: 11px; color: #7F77DD; margin-top: 4px; }

    /* BOTTOM SECTION */
    .bottom-section { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-top: 4px; }

    /* PROGRESS PER MATKUL */
    .progress-card { background: #fff; border-radius: 10px; padding: 16px 20px; border: 1px solid #e2e8f0; }
    .progress-title { font-size: 14px; font-weight: bold; color: #1e293b; margin-bottom: 14px; }
    .progress-item { margin-bottom: 12px; }
    .progress-item-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 4px; }
    .progress-matkul-name { font-size: 12px; color: #1e293b; font-weight: 500; display: flex; align-items: center; gap: 6px; }
    .progress-dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }
    .progress-count { font-size: 11px; color: #64748b; }
    .progress-bar-bg { background: #f1f3f8; border-radius: 99px; height: 7px; width: 100%; }
    .progress-bar-fill { height: 7px; border-radius: 99px; transition: width 0.6s ease; }

    /* MODE FOKUS */
    .fokus-card { background: #fff; border-radius: 10px; padding: 16px 20px; border: 1px solid #e2e8f0; }
    .fokus-header { display: flex; align-items: center; gap: 8px; font-size: 14px; font-weight: bold; color: #1e293b; margin-bottom: 12px; }
    .fokus-body { background: #FFF4E5; border-radius: 10px; padding: 14px 16px; text-align: center; }
    .fokus-label { font-size: 11px; font-weight: bold; color: #C05621; letter-spacing: 0.5px; margin-bottom: 6px; }
    .fokus-judul { font-size: 18px; font-weight: bold; color: #1e293b; margin-bottom: 4px; }
    .fokus-matkul { font-size: 12px; color: #64748b; margin-bottom: 10px; }
    .fokus-deadline { font-size: 13px; font-weight: bold; color: #A32D2D; }
    .fokus-empty { text-align: center; color: #94a3b8; font-size: 13px; font-style: italic; padding: 20px 0; }
  </style>
</head>
<body>

  <div class="sidebar">
    <div class="user-info">
      <div class="avatar"><%= inisial %></div>
      <div>
        <div style="font-size:13px;font-weight:bold;color:#1e293b"><%= session.getAttribute("nama") %></div>
        <div style="font-size:11px;color:#64748b">Manajemen Tugas</div>
      </div>
    </div>
    <a href="dashboard.jsp" class="nav-item active">&#127968; Dashboard</a>
    <a href="daftarTugas.jsp" class="nav-item">&#128203; Semua tugas</a>
    <a href="tambahTugas.jsp" class="nav-item">&#43; Tambah tugas</a>
    <a href="statistik.jsp" class="nav-item">&#128202; Statistik</a>
    <div style="flex:1"></div>
    <a href="index.jsp" class="nav-item" style="color:#A32D2D">&#128682; Keluar</a>
  </div>

  <div class="main">
    <div class="topbar">
      <div>
        <div style="font-size:18px;font-weight:bold;color:#1e293b">
          Selamat datang, <%= session.getAttribute("nama") %>! 👋
        </div>
        <div style="font-size:12px;color:#64748b;margin-top:2px" id="tanggal-hari"></div>
      </div>
    </div>

    <div class="motivasi-card">
      <div class="motivasi-text"><%= motivasiHariIni %></div>
      <div class="motivasi-label">💜 Motivasi hari ini</div>
    </div>

	
    <% if(!notifDeadline.isEmpty()) { %>
    <div style="background:#FFF4E5;border:1px solid #F6AD55;padding:14px;border-radius:10px;margin-bottom:16px;">
      <div style="font-weight:bold;color:#C05621;margin-bottom:8px;">🔔 Notifikasi Deadline</div>
      <div style="font-size:13px;color:#7B341E;"><%= notifDeadline %></div>
    </div>
    <% } %>

    <div class="stats">
      <div class="stat-card">
        <div class="label">Total tugas</div>
        <div class="value"><%= totalTugas %></div>
        <div class="sub">Tugas tercatat</div>
      </div>
      <div class="stat-card">
        <div class="label">Selesai</div>
        <div class="value" style="color:#0F6E56"><%= jumlahSelesai %></div>
        <div class="sub" style="color:#0F6E56"><%= pctSelesai %>% selesai</div>
      </div>
      <div class="stat-card">
        <div class="label">Belum selesai</div>
        <div class="value" style="color:#854F0B"><%= belumSelesai %></div>
        <div class="sub">Perlu dikerjakan</div>
      </div>
      <div class="stat-card">
        <div class="label">Deadline terdekat</div>
        <div class="value" style="font-size:14px;margin-top:4px;color:#A32D2D">
          <%= (totalTugas > 0 && minSisa != Long.MAX_VALUE) ? deadlineUrgentLabel : "-" %>
        </div>
        <div class="sub" style="color:#A32D2D">
          <%= (totalTugas > 0) ? tugasPalingUrgent : "Tidak ada tugas" %>
        </div>
      </div>
    </div>

    <!-- TUGAS AKTIF -->
    <div class="card">
      <div class="card-header">
  		<div class="card-title">Tugas aktif</div>
  		<input type="text" id="searchInput" placeholder="🔍 Cari judul atau matkul..."
    			oninput="filterTugas()"
    			style="padding:7px 12px;border:1px solid #e2e8f0;border-radius:8px;
           		font-size:13px;width:240px;outline:none;">
		</div>
      <table>
        <thead>
          <tr>
            <th>Judul tugas</th>
            <th>Deskripsi</th>
            <th>Mata kuliah</th>
            <th>Deadline</th>
            <th>Prioritas</th>
            <th>Aksi</th>
            <th>Hapus</th>
          </tr>
        </thead>
        <tbody>
          <% if(listTugas == null || listTugas.isEmpty()) { %>
          <tr class="tugas-row">
            <td colspan="7" style="text-align:center;color:#94a3b8;padding:40px 0;font-style:italic;">
              📭 Belum ada tugas aktif. Silakan tambah tugas baru!
            </td>
          </tr>
          <% } else { for(Tugas t : listTugas) { %>
         <tr class="tugas-row">
            <td><strong><%= t.getJudul() %></strong></td>
            <td><%= t.getDeskripsi() %></td>
            <td><span class="matkul-badge"><%= t.getMatkul() %></span></td>
            <td><%= t.getDeadline() %></td>
            <td><span class="pill <%= t.getPrioritas().toLowerCase() %>"><%= t.getPrioritas() %></span></td>

            <!-- Aksi: Selesai + Edit -->
            <td>
              <div style="display:flex;gap:6px;align-items:center;flex-wrap:wrap;">
                <% if("selesai".equals(t.getStatus())) { %>
                  <span style="font-size:12px;color:#0F6E56;font-weight:bold;">✓ Selesai</span>
                <% } else { %>
                  <a href="TugasServlet?action=selesai&id=<%= t.getId() %>"
                     class="btn-selesai"
                     onclick="return confirm('Tandai tugas ini sebagai selesai?')">✓ Selesai</a>
                <% } %>
                <button class="btn-edit-tbl" onclick="openEditModal(
                  '<%= t.getId() %>',
                  '<%= t.getJudul().replace("'", "\\'").replace("\"", "&quot;") %>',
                  '<%= t.getDeskripsi() != null ? t.getDeskripsi().replace("'", "\\'").replace("\"", "&quot;") : "" %>',
                  '<%= t.getMatkul() %>',
                  '<%= t.getDeadline() %>',
                  '<%= t.getPrioritas() %>'
                )">✏ Edit</button>
              </div>
            </td>

            <!-- Hapus: hanya aktif jika sudah selesai -->
            <td>
              <% if("selesai".equals(t.getStatus())) { %>
                <a href="TugasServlet?action=hapus&id=<%= t.getId() %>"
                   onclick="return confirm('Hapus tugas ini?')"
                   style="font-size:12px;color:#A32D2D;font-weight:bold;text-decoration:none;
                          border:1px solid #FCEBEB;padding:4px 10px;border-radius:6px;background:#FCEBEB;">
                  🗑 Hapus
                </a>
              <% } else { %>
                <span style="font-size:12px;color:#cbd5e1;cursor:not-allowed;
                             border:1px solid #e2e8f0;padding:4px 10px;border-radius:6px;"
                      title="Selesaikan tugas dulu sebelum menghapus">
                  🔒 Hapus
                </span>
              <% } %>
            </td>
          </tr>
          <% } } %>
        </tbody>
      </table>
    </div>

    <!-- BOTTOM: PROGRESS + MODE FOKUS -->
    <div class="bottom-section">

      <!-- PROGRESS PER MATKUL -->
      <div class="progress-card">
        <div class="progress-title">📊 Progress per matkul</div>
        <% if(progressMatkul.isEmpty()) { %>
          <div class="fokus-empty">Belum ada data matkul.</div>
        <% } else {
             String[] colors = {"#7F77DD","#27AE60","#F39C12","#E74C3C","#3498DB","#9B59B6"};
             int ci = 0;
             for(Map.Entry<String, int[]> entry : progressMatkul.entrySet()) {
               String mk = entry.getKey();
               int total = entry.getValue()[0];
               int selesai = entry.getValue()[1];
               int pct = (total > 0) ? (selesai * 100 / total) : 0;
               String color = colors[ci % colors.length];
               ci++;
        %>
        <div class="progress-item">
          <div class="progress-item-header">
            <div class="progress-matkul-name">
              <span class="progress-dot" style="background:<%= color %>"></span>
              <%= mk %>
            </div>
            <div class="progress-count"><%= selesai %>/<%= total %></div>
          </div>
          <div class="progress-bar-bg">
            <div class="progress-bar-fill" style="width:<%= pct %>%;background:<%= color %>"></div>
          </div>
        </div>
        <% } } %>
      </div>

      <!-- MODE FOKUS -->
      <div class="fokus-card">
        <div class="fokus-header">🎯 Mode fokus</div>
        <% if(tugasPalingUrgent.isEmpty()) { %>
          <div class="fokus-empty">🎉 Tidak ada tugas mendesak!</div>
        <% } else { %>
        <div class="fokus-body">
          <div class="fokus-label">PALING URGENT SEKARANG</div>
          <div class="fokus-judul"><%= tugasPalingUrgent %></div>
          <div class="fokus-matkul"><%= matkulUrgent %></div>
          <div class="fokus-deadline">⚠️ <%= deadlineUrgentLabel %></div>
        </div>
        <% } %>
      </div>

    </div>
  </div>


  <!-- ===== MODAL EDIT ===== -->
  <div id="modalEdit" style="display:none;position:fixed;inset:0;
       background:rgba(0,0,0,0.4);z-index:999;align-items:center;justify-content:center;">
    <div style="background:#fff;border-radius:12px;width:440px;max-width:95%;
         overflow:hidden;box-shadow:0 8px 32px rgba(0,0,0,0.18);">

      <div style="padding:14px 18px;border-bottom:1px solid #e2e8f0;
           display:flex;justify-content:space-between;align-items:center;">
        <strong style="font-size:14px;color:#1e293b;">✏ Edit Tugas</strong>
        <button onclick="closeEditModal()"
          style="background:none;border:none;cursor:pointer;font-size:18px;color:#94a3b8;">✕</button>
      </div>

      <form action="TugasServlet" method="post">
        <input type="hidden" name="action" value="edit">
        <div style="padding:18px;display:flex;flex-direction:column;gap:12px;">
          <input type="hidden" id="editId" name="id">

          <div>
            <label style="font-size:11px;color:#64748b;display:block;margin-bottom:4px;">JUDUL TUGAS</label>
            <input type="text" id="editJudul" name="judul" required
              style="width:100%;padding:8px 10px;border:1px solid #e2e8f0;border-radius:8px;
                     font-size:13px;box-sizing:border-box;">
          </div>

          <div>
            <label style="font-size:11px;color:#64748b;display:block;margin-bottom:4px;">DESKRIPSI</label>
            <textarea id="editDeskripsi" name="deskripsi" rows="2"
              style="width:100%;padding:8px 10px;border:1px solid #e2e8f0;border-radius:8px;
                     font-size:13px;resize:vertical;box-sizing:border-box;font-family:Arial;"></textarea>
          </div>

          <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
            <div>
              <label style="font-size:11px;color:#64748b;display:block;margin-bottom:4px;">MATA KULIAH</label>
              <input type="text" id="editMatkul" name="matkul" required
                style="width:100%;padding:8px 10px;border:1px solid #e2e8f0;border-radius:8px;
                       font-size:13px;box-sizing:border-box;">
            </div>
            <div>
              <label style="font-size:11px;color:#64748b;display:block;margin-bottom:4px;">DEADLINE</label>
              <input type="date" id="editDeadline" name="deadline" required
                style="width:100%;padding:8px 10px;border:1px solid #e2e8f0;border-radius:8px;
                       font-size:13px;box-sizing:border-box;">
            </div>
          </div>

          <div>
            <label style="font-size:11px;color:#64748b;display:block;margin-bottom:4px;">PRIORITAS</label>
            <select id="editPrioritas" name="prioritas"
              style="width:100%;padding:8px 10px;border:1px solid #e2e8f0;border-radius:8px;font-size:13px;">
              <option value="Tinggi">Tinggi</option>
              <option value="Sedang">Sedang</option>
              <option value="Rendah">Rendah</option>
            </select>
          </div>
        </div>

        <div style="padding:12px 18px;border-top:1px solid #e2e8f0;
             display:flex;justify-content:flex-end;gap:8px;">
          <button type="button" onclick="closeEditModal()"
            style="padding:7px 16px;border:1px solid #e2e8f0;background:transparent;
                   border-radius:8px;cursor:pointer;font-size:13px;color:#64748b;">
            Batal
          </button>
          <button type="submit"
            style="padding:7px 16px;background:#534AB7;color:#fff;border:none;
                   border-radius:8px;cursor:pointer;font-weight:bold;font-size:13px;">
            💾 Simpan
          </button>
        </div>
      </form>
    </div>
  </div>


  <script>
    // Tanggal
    const hari = ['Minggu','Senin','Selasa','Rabu','Kamis','Jumat','Sabtu'];
    const bulan = ['Januari','Februari','Maret','April','Mei','Juni','Juli','Agustus','September','Oktober','November','Desember'];
    const now = new Date();
    document.getElementById('tanggal-hari').textContent =
      hari[now.getDay()] + ', ' + now.getDate() + ' ' + bulan[now.getMonth()] + ' ' + now.getFullYear();

    // Modal Edit
    function openEditModal(id, judul, deskripsi, matkul, deadline, prioritas) {
      document.getElementById('editId').value        = id;
      document.getElementById('editJudul').value     = judul;
      document.getElementById('editDeskripsi').value = deskripsi;
      document.getElementById('editMatkul').value    = matkul;
      document.getElementById('editDeadline').value  = deadline;
      document.getElementById('editPrioritas').value = prioritas;
      document.getElementById('modalEdit').style.display = 'flex';
    }
    function closeEditModal() {
      document.getElementById('modalEdit').style.display = 'none';
    }
    
    function filterTugas() {
    	  const keyword = document.getElementById('searchInput').value.toLowerCase();
    	  const rows = document.querySelectorAll('.tugas-row');
    	  rows.forEach(row => {
    	    const judul = row.cells[0].textContent.toLowerCase();
    	    const matkul = row.cells[2].textContent.toLowerCase();
    	    row.style.display = (judul.includes(keyword) || matkul.includes(keyword)) ? '' : 'none';
    	  });
    	}
    
    document.getElementById('modalEdit').addEventListener('click', function(e) {
      if (e.target === this) closeEditModal();
    });
  </script>

</body>
</html>
