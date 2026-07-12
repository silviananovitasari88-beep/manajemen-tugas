<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="model.Tugas" %>
<%@ page import="dao.TugasDAO" %>
<%  
	Integer userId = (Integer) session.getAttribute("userId");
		if (userId == null) { response.sendRedirect("index.jsp"); return; }
		
    TugasDAO dao = new TugasDAO();
    List<Tugas> daftarTugas = dao.getTugasByUser(userId);

    int total = 0, tinggi = 0, sedang = 0, rendah = 0;
    int selesai = 0, belumSelesai = 0;

    // Hitung per matkul
    Map<String, Integer> perMatkul = new LinkedHashMap<>();

    if(daftarTugas != null){
        total = daftarTugas.size();
        for(Tugas t : daftarTugas){
            // Prioritas
            if(t.getPrioritas().equalsIgnoreCase("Tinggi")) tinggi++;
            else if(t.getPrioritas().equalsIgnoreCase("Sedang")) sedang++;
            else if(t.getPrioritas().equalsIgnoreCase("Rendah")) rendah++;

            // Status
            if("selesai".equalsIgnoreCase(t.getStatus())) selesai++;
            else belumSelesai++;

            // Per matkul
            String mk = t.getMatkul();
            perMatkul.put(mk, perMatkul.getOrDefault(mk, 0) + 1);
        }
    }

    int pct = (total > 0) ? (selesai * 100 / total) : 0;

    // Siapkan data matkul untuk chart JS
    StringBuilder matkulLabels = new StringBuilder();
    StringBuilder matkulData = new StringBuilder();
    String[] barColors = {"#7F77DD","#1D9E75","#EF9F27","#E24B4A","#378ADD","#D4537E"};
    StringBuilder matkulColors = new StringBuilder();
    int ci = 0;
    for(Map.Entry<String, Integer> e : perMatkul.entrySet()){
        if(matkulLabels.length() > 0){ matkulLabels.append(","); matkulData.append(","); matkulColors.append(","); }
        matkulLabels.append("'").append(e.getKey()).append("'");
        matkulData.append(e.getValue());
        matkulColors.append("'").append(barColors[ci % barColors.length]).append("'");
        ci++;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Statistik Tugas</title>
<style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: Arial, sans-serif; }
    body { background: #f1f3f8; min-height: 100vh; }

    .sidebar { width: 200px; background: #fff; border-right: 1px solid #e2e8f0; padding: 20px 14px; display: flex; flex-direction: column; gap: 4px; position: fixed; height: 100vh; }
    .avatar { width: 36px; height: 36px; border-radius: 50%; background: #EEEDFE; color: #534AB7; display: flex; align-items: center; justify-content: center; font-weight: bold; font-size: 13px; }
    .user-info { display: flex; align-items: center; gap: 8px; margin-bottom: 16px; padding-bottom: 14px; border-bottom: 1px solid #e2e8f0; }
    .nav-item { display: flex; align-items: center; gap: 8px; padding: 9px 12px; border-radius: 8px; font-size: 13px; color: #64748b; text-decoration: none; }
    .nav-item:hover { background: #f1f3f8; }
    .nav-item.active { background: #f1f3f8; color: #1e293b; font-weight: bold; border: 1px solid #e2e8f0; }

    .main { margin-left: 200px; padding: 24px; }

    .page-title { font-size: 18px; font-weight: bold; color: #1e293b; margin-bottom: 20px; }

    .stat-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; margin-bottom: 20px; }
    .stat-card { background: #fff; border-radius: 10px; padding: 16px; border: 1px solid #e2e8f0; }
    .stat-label { font-size: 12px; color: #64748b; margin-bottom: 6px; }
    .stat-value { font-size: 28px; font-weight: bold; }

    .chart-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-bottom: 20px; }
    .chart-card { background: #fff; border-radius: 10px; padding: 16px 20px; border: 1px solid #e2e8f0; }
    .chart-title { font-size: 14px; font-weight: bold; color: #1e293b; margin-bottom: 12px; }

    .legend { display: flex; flex-wrap: wrap; gap: 10px; margin-bottom: 12px; }
    .legend-item { display: flex; align-items: center; gap: 5px; font-size: 12px; color: #64748b; }
    .legend-dot { width: 10px; height: 10px; border-radius: 2px; }

    .progress-bar-bg { background: #f1f3f8; border-radius: 99px; height: 8px; margin-top: 8px; }
    .progress-bar-fill { height: 8px; border-radius: 99px; background: #534AB7; }
</style>
</head>
<body>

<div class="sidebar">
    <div class="user-info">
        	<div class="avatar"><%= session.getAttribute("nama") != null ? ((String)session.getAttribute("nama")).substring(0,2).toUpperCase() : "U" %></div>
			<div style="font-size:13px;font-weight:bold;color:#1e293b"><%= session.getAttribute("nama") %></div>
            <div style="font-size:11px;color:#64748b">Manajemen Tugas</div>
            </div>
       
    <a href="dashboard.jsp" class="nav-item">&#127968; Dashboard</a>
    <a href="daftarTugas.jsp" class="nav-item">&#128203; Semua tugas</a>
    <a href="tambahTugas.jsp" class="nav-item">&#43; Tambah tugas</a>
    <a href="statistik.jsp" class="nav-item active">&#128202; Statistik</a>
    <div style="flex:1"></div>
    <a href="index.jsp" class="nav-item" style="color:#A32D2D">&#128682; Keluar</a>
</div>

<div class="main">
    <div class="page-title">📊 Statistik Tugas</div>

    <!-- STAT CARDS -->
    <div class="stat-grid">
        <div class="stat-card">
            <div class="stat-label">Total tugas</div>
            <div class="stat-value" style="color:#1e293b"><%= total %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Sudah selesai</div>
            <div class="stat-value" style="color:#0F6E56"><%= selesai %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Belum selesai</div>
            <div class="stat-value" style="color:#854F0B"><%= belumSelesai %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Progress keseluruhan</div>
            <div class="stat-value" style="color:#534AB7"><%= pct %>%</div>
            <div class="progress-bar-bg">
                <div class="progress-bar-fill" style="width:<%= pct %>%"></div>
            </div>
        </div>
    </div>

    <!-- CHART GRID -->
    <div class="chart-grid">
        <!-- DONUT PRIORITAS -->
        <div class="chart-card">
            <div class="chart-title">Prioritas tugas</div>
            <div class="legend">
                <div class="legend-item"><div class="legend-dot" style="background:#A32D2D"></div>Tinggi (<%= tinggi %>)</div>
                <div class="legend-item"><div class="legend-dot" style="background:#854F0B"></div>Sedang (<%= sedang %>)</div>
                <div class="legend-item"><div class="legend-dot" style="background:#0C447C"></div>Rendah (<%= rendah %>)</div>
            </div>
            <div style="position:relative;width:100%;height:200px;">
                <canvas id="chartPrioritas" role="img" aria-label="Donut chart prioritas tugas">Tinggi: <%= tinggi %>, Sedang: <%= sedang %>, Rendah: <%= rendah %></canvas>
            </div>
        </div>

        <!-- DONUT STATUS -->
        <div class="chart-card">
            <div class="chart-title">Status penyelesaian</div>
            <div class="legend">
                <div class="legend-item"><div class="legend-dot" style="background:#0F6E56"></div>Selesai (<%= selesai %>)</div>
                <div class="legend-item"><div class="legend-dot" style="background:#D3D1C7"></div>Belum selesai (<%= belumSelesai %>)</div>
            </div>
            <div style="position:relative;width:100%;height:200px;">
                <canvas id="chartStatus" role="img" aria-label="Donut chart status tugas">Selesai: <%= selesai %>, Belum: <%= belumSelesai %></canvas>
            </div>
        </div>
    </div>

    <!-- BAR CHART PER MATKUL -->
    <div class="chart-card">
        <div class="chart-title">Jumlah tugas per mata kuliah</div>
        <div style="position:relative;width:100%;height:200px;">
            <canvas id="chartMatkul" role="img" aria-label="Bar chart tugas per mata kuliah"></canvas>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script>
    new Chart(document.getElementById('chartPrioritas'), {
        type: 'doughnut',
        data: {
            labels: ['Tinggi','Sedang','Rendah'],
            datasets: [{ data: [<%= tinggi %>, <%= sedang %>, <%= rendah %>], backgroundColor: ['#A32D2D','#854F0B','#0C447C'], borderWidth: 0 }]
        },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } } }
    });

    new Chart(document.getElementById('chartStatus'), {
        type: 'doughnut',
        data: {
            labels: ['Selesai','Belum selesai'],
            datasets: [{ data: [<%= selesai %>, <%= belumSelesai %>], backgroundColor: ['#0F6E56','#D3D1C7'], borderWidth: 0 }]
        },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } } }
    });

    new Chart(document.getElementById('chartMatkul'), {
        type: 'bar',
        data: {
            labels: [<%= matkulLabels %>],
            datasets: [{ data: [<%= matkulData %>], backgroundColor: [<%= matkulColors %>], borderWidth: 0, borderRadius: 6 }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { ticks: { font: { size: 12 } }, grid: { display: false } },
                y: { ticks: { stepSize: 1, font: { size: 12 } }, grid: { color: 'rgba(0,0,0,0.05)' } }
            }
        }
    });
</script>
</body>
</html>
