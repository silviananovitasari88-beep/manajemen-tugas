<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Selamat Datang — Manajemen Tugas</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f4f7fc; /* Mengubah background sedikit lebih fresh */
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 2.5rem 1rem;
        }
        
        /* KUNCI DESKTOP: Menaikkan max-width dari 480px menjadi 1000px agar melebar */
        .container {
            background: #fff;
            border-radius: 24px; /* Sudut lebih smooth */
            border: 1px solid #e8e8ec;
            padding: 3.5rem 3rem; /* Padding diperluas khas desktop */
            max-width: 1000px; 
            width: 100%;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.04); /* Tambah bayangan tipis */
        }
        
        .icon { font-size: 55px; margin-bottom: 1.2rem; } /* Icon diperbesar */
        h1 { font-size: 36px; font-weight: 600; margin-bottom: 0.6rem; color: #1a1a2e; } /* Judul diperbesar */
        .subtitle { font-size: 18px; color: #475569; margin-bottom: 0.4rem; } /* Teks diperbesar */
        .tagline { font-size: 14px; color: #64748b; margin-bottom: 2.5rem; }
        
        .btn-group { display: flex; gap: 16px; justify-content: center; margin-bottom: 3rem; }
        
        .btn-primary {
            background: #1a56a8; color: #fff; border: none;
            padding: 14px 40px; border-radius: 10px; font-size: 16px;
            font-weight: 600; cursor: pointer; text-decoration: none;
            transition: background 0.2s;
        }
        .btn-primary:hover { background: #134385; }
        
        .btn-secondary {
            background: transparent; color: #1a1a2e;
            border: 1px solid #cbd5e1; padding: 14px 40px;
            border-radius: 10px; font-size: 16px; text-decoration: none;
            font-weight: 500; transition: background 0.2s;
        }
        .btn-secondary:hover { background: #f8fafc; }
        
        .divider { border: none; border-top: 1px solid #f1f5f9; margin-bottom: 2rem; }
        .features-label { font-size: 12px; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 1.5rem; font-weight: 700; }
        
        /* TAMPILAN FITUR: Tetap grid 2 kolom, tapi di desktop space-nya jauh lebih lega */
        .features { 
            display: grid; 
            grid-template-columns: 1fr 1fr; 
            gap: 20px; 
            text-align: left; 
        }
        .feature-card { 
            background: #f8fafc; 
            border: 1px solid #f1f5f9; 
            border-radius: 14px; 
            padding: 1.5rem; 
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .feature-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.02);
        }
        .feature-icon { font-size: 24px; margin-bottom: 10px; }
        .feature-title { font-size: 15px; font-weight: 600; color: #1a1a2e; margin-bottom: 4px; }
        .feature-desc { font-size: 13px; color: #64748b; line-height: 1.5; }
        
        /* RESPONSIVE: Otomatis mengecil rapi kalau dibuka di HP */
        @media (max-width: 768px) {
            .container { padding: 2rem 1.5rem; }
            h1 { font-size: 26px; }
            .features { grid-template-columns: 1fr; gap: 12px; } /* Jadi 1 kolom kalau di HP */
            .btn-group { flex-direction: column; width: 100%; gap: 10px; }
            .btn-primary, .btn-secondary { text-align: center; width: 100%; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="icon">📋</div>
        <h1>Selamat Datang!</h1>
        <p class="subtitle">Aplikasi Manajemen Tugas Mahasiswa</p>
        <p class="tagline">Kelola semua tugasmu dalam satu tempat — terorganisir, tepat waktu.</p>
        
        <div class="btn-group">
            <a href="login.jsp" class="btn-primary">Masuk</a>
            <a href="register.jsp" class="btn-secondary">Daftar</a>
        </div>
        
        <hr class="divider">
        <p class="features-label">Fitur utama</p>
        
        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">📊</div>
                <p class="feature-title">Sorting otomatis</p>
                <p class="feature-desc">Urutkan tugas berdasarkan deadline atau tingkat prioritas secara cerdas.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔍</div>
                <p class="feature-title">Cari cepat</p>
                <p class="feature-desc">Temukan tugas spesifik dengan mudah hanya lewat judul atau mata kuliah.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">📈</div>
                <p class="feature-title">Progress & statistik</p>
                <p class="feature-desc">Pantau persentase penyelesaian tugas kamu per mata kuliah secara real-time.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">⏰</div>
                <p class="feature-title">Deadline alert</p>
                <p class="feature-desc">Pengingat otomatis untuk tugas-tugas urgent yang mendekati batas waktu.</p>
            </div>
        </div>
    </div>
</body>
</html>