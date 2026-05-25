<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.BahanBakuDAO, java.util.List, model.BahanBaku" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect("login.jsp"); return; }
    String role = (String) session.getAttribute("role");
    String nama = (String) session.getAttribute("nama");
    BahanBakuDAO dao = new BahanBakuDAO();
    List<BahanBaku> menipis = new java.util.ArrayList<BahanBaku>();
    List<BahanBaku> semuaBahan = new java.util.ArrayList<BahanBaku>();
    if (!"supplier".equals(role)) {
        menipis = dao.getStokMenuipis();
        semuaBahan = dao.getAll();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Seblak Prasmanan Simpang</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { display: flex; min-height: 100vh; }
        .main-content { margin-left: var(--sidebar-w); flex: 1; padding: 36px; background: var(--surface2); min-height: 100vh; }

        .hero-banner {
            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 50%, #0ea5e9 100%);
            border-radius: 20px;
            padding: 40px 48px;
            margin-bottom: 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(30,58,138,0.25);
        }
        .hero-banner::before {
            content: '';
            position: absolute;
            top: -60px; right: -60px;
            width: 280px; height: 280px;
            border-radius: 50%;
            background: rgba(255,255,255,0.06);
        }
        .hero-banner::after {
            content: '';
            position: absolute;
            bottom: -80px; right: 120px;
            width: 200px; height: 200px;
            border-radius: 50%;
            background: rgba(255,255,255,0.04);
        }
        .hero-left {
            position: relative; z-index: 1;
            flex: 1;
        }
        .hero-left h1 {
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 26px; font-weight: 800;
            color: #fff; letter-spacing: -0.4px;
            margin-bottom: 8px;
            display: flex; align-items: center; gap: 10px;
        }
        .hero-left p {
            font-size: 14px;
            color: rgba(255,255,255,0.7);
            max-width: 420px;
            line-height: 1.7;
            margin-bottom: 20px;
        }
        .hero-tags { display: flex; gap: 10px; flex-wrap: wrap; }
        .hero-tag {
            background: rgba(255,255,255,0.15);
            color: #fff;
            border: 1px solid rgba(255,255,255,0.25);
            padding: 5px 14px;
            border-radius: 99px;
            font-size: 12px;
            font-weight: 600;
        }
        .hero-right {
            position: relative; z-index: 1;
            text-align: center;
            flex-shrink: 0;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 28px;
        }
        .info-card {
            background: #fff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e2eaf8;
            box-shadow: 0 2px 12px rgba(30,64,175,0.07);
            display: flex;
            align-items: center;
            gap: 16px;
            transition: all 0.22s ease;
        }
        .info-card:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(30,64,175,0.13); }
        .info-icon {
            width: 52px; height: 52px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 24px; flex-shrink: 0;
        }
        .info-icon.blue   { background: #dbeafe; }
        .info-icon.green  { background: #dcfce7; }
        .info-icon.yellow { background: #fef3c7; }
        .info-icon.red    { background: #fee2e2; }
        .info-label { font-size: 11.5px; font-weight: 600; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.6px; }
        .info-value { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 22px; font-weight: 800; color: #1e3a8a; margin-top: 2px; }
        .info-sub { font-size: 11.5px; color: #94a3b8; margin-top: 2px; }

        .about-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 28px;
        }
        .about-card {
            background: #fff;
            border-radius: 16px;
            padding: 28px;
            border: 1px solid #e2eaf8;
            box-shadow: 0 2px 12px rgba(30,64,175,0.07);
        }
        .about-card h4 {
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 15px; font-weight: 800;
            color: #1e3a8a;
            margin-bottom: 16px;
        }
        .value-list { list-style: none; display: flex; flex-direction: column; gap: 10px; }
        .value-list li {
            display: flex; align-items: flex-start; gap: 10px;
            font-size: 13.5px; color: #475569; line-height: 1.5;
        }
        .value-dot {
            width: 8px; height: 8px;
            border-radius: 50%;
            background: linear-gradient(135deg, #3b82f6, #38bdf8);
            flex-shrink: 0; margin-top: 6px;
        }
        .tip-list { display: flex; flex-direction: column; gap: 10px; }
        .tip-item {
            display: flex; align-items: center; gap: 12px;
            padding: 10px 14px;
            background: #f8faff;
            border-radius: 10px;
            border: 1px solid #e2eaf8;
            font-size: 13px; color: #334155;
        }
        .tip-icon { font-size: 18px; flex-shrink: 0; }

        .quote-banner {
            background: linear-gradient(90deg, #0f1f5c, #1d4ed8);
            border-radius: 16px;
            padding: 28px 36px;
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 28px;
        }
        .quote-icon { font-size: 40px; flex-shrink: 0; }
        .quote-text {
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 16px; font-weight: 700;
            color: #fff; font-style: italic;
        }
        .quote-author { font-size: 12px; color: rgba(255,255,255,0.5); margin-top: 4px; }
    </style>
</head>
<body>
<%@ include file="includes/navbar.jsp" %>
<div class="main-content">

    <% if (!"supplier".equals(role) && !menipis.isEmpty()) { %>
    <div class="alert alert-warning" style="margin-bottom:20px;">
        ⚠️ <strong><%= menipis.size() %> bahan baku</strong> stoknya menipis dan perlu segera direstok!
    </div>
    <% } %>

    <!-- Hero Banner -->
    <div class="hero-banner">
        <div class="hero-left">
            <h1>
                <img src="css/logo_mitra.png" alt="Logo"
                     style="width:40px; height:40px; object-fit:contain; border-radius:8px;">
                Seblak Prasmanan Simpang
            </h1>
            <p>
                UMKM kuliner khas Bandung yang menyajikan seblak prasmanan dengan
                cita rasa autentik dan bahan baku berkualitas. Dikelola dengan sistem
                manajemen stok modern untuk memastikan kualitas terjaga setiap hari.
            </p>
            <div class="hero-tags">
                <span class="hero-tag">🌶️ Seblak Khas Bandung</span>
                <span class="hero-tag">🥘 Prasmanan</span>
                <span class="hero-tag">📦 Stok Terkelola</span>
                <span class="hero-tag">✅ Kualitas Terjamin</span>
            </div>
        </div>
        <div class="hero-right">
            <img src="css/logo_mitra.png" alt="Logo"
                 style="width:130px; height:130px; object-fit:contain; border-radius:16px;
                        filter: drop-shadow(0 8px 24px rgba(0,0,0,0.3));
                        animation: float 3s ease-in-out infinite;">
        </div>
    </div>

    <!-- Info Cards -->
    <div class="info-grid">
        <div class="info-card">
            <div class="info-icon blue">👤</div>
            <div>
                <div class="info-label">Pengguna Aktif</div>
                <div class="info-value"><%= nama %></div>
                <div class="info-sub" style="text-transform:capitalize;">Role: <%= role %></div>
            </div>
        </div>

        <% if ("pemilik".equals(role)) { %>
        <div class="info-card">
            <div class="info-icon green">📦</div>
            <div>
                <div class="info-label">Total Bahan Baku</div>
                <div class="info-value"><%= semuaBahan.size() %></div>
                <div class="info-sub">jenis bahan terdaftar</div>
            </div>
        </div>
        <div class="info-card">
            <div class="info-icon <%= menipis.isEmpty() ? "green" : "red" %>">
                <%= menipis.isEmpty() ? "✅" : "⚠️" %>
            </div>
            <div>
                <div class="info-label">Stok Menipis</div>
                <div class="info-value"><%= menipis.size() %></div>
                <div class="info-sub"><%= menipis.isEmpty() ? "Semua stok aman" : "perlu segera direstok" %></div>
            </div>
        </div>

        <% } else if ("karyawan".equals(role)) { %>
        <div class="info-card">
            <div class="info-icon green">📦</div>
            <div>
                <div class="info-label">Total Bahan Baku</div>
                <div class="info-value"><%= semuaBahan.size() %></div>
                <div class="info-sub">jenis bahan tersedia</div>
            </div>
        </div>
        <div class="info-card">
            <div class="info-icon yellow">🔔</div>
            <div>
                <div class="info-label">Stok Perlu Perhatian</div>
                <div class="info-value"><%= menipis.size() %></div>
                <div class="info-sub"><%= menipis.isEmpty() ? "Semua aman" : "bahan menipis" %></div>
            </div>
        </div>

        <% } else if ("supplier".equals(role)) { %>
        <div class="info-card">
            <div class="info-icon green">🤝</div>
            <div>
                <div class="info-label">Status Mitra</div>
                <div class="info-value">Aktif</div>
                <div class="info-sub">Supplier terdaftar</div>
            </div>
        </div>
        <div class="info-card">
            <div class="info-icon yellow">📋</div>
            <div>
                <div class="info-label">Sistem</div>
                <div class="info-value">Online</div>
                <div class="info-sub">Siap terima pesanan</div>
            </div>
        </div>
        <% } %>
    </div>

    <!-- Quote -->
    <div class="quote-banner">
        <div class="quote-icon">💬</div>
        <div>
            <div class="quote-text">"Kualitas bahan baku yang baik adalah kunci cita rasa seblak yang selalu dirindukan pelanggan."</div>
            <div class="quote-author">— Filosofi Seblak Prasmanan Simpang</div>
        </div>
    </div>

    <!-- About Section -->
    <div class="about-grid">
        <div class="about-card">
            <h4>🌟 Nilai Usaha Kami</h4>
            <ul class="value-list">
                <li><div class="value-dot"></div><span><strong>Kualitas Terjamin</strong> — Bahan baku segar dipilih langsung dari supplier terpercaya setiap hari</span></li>
                <li><div class="value-dot"></div><span><strong>Rasa Autentik</strong> — Resep seblak khas Bandung dengan bumbu rahasia turun-temurun</span></li>
                <li><div class="value-dot"></div><span><strong>Pelayanan Ramah</strong> — Sistem prasmanan yang memudahkan pelanggan memilih sesuai selera</span></li>
                <li><div class="value-dot"></div><span><strong>Harga Terjangkau</strong> — Menjangkau semua kalangan tanpa mengorbankan kualitas</span></li>
                <li><div class="value-dot"></div><span><strong>Manajemen Modern</strong> — Pengelolaan stok digital untuk menjaga ketersediaan bahan setiap saat</span></li>
            </ul>
        </div>
        <div class="about-card">
            <h4>💡 Tips Pengelolaan Stok</h4>
            <div class="tip-list">
                <div class="tip-item"><span class="tip-icon">📊</span><span>Pantau stok bahan baku setiap hari sebelum operasional dimulai</span></div>
                <div class="tip-item"><span class="tip-icon">🔔</span><span>Segera buat pesanan ketika stok mendekati batas minimum</span></div>
                <div class="tip-item"><span class="tip-icon">🤝</span><span>Jaga komunikasi baik dengan supplier untuk kelancaran pasokan</span></div>
                <div class="tip-item"><span class="tip-icon">📝</span><span>Catat setiap pemakaian stok keluar untuk akurasi laporan</span></div>
                <div class="tip-item"><span class="tip-icon">📈</span><span>Cek laporan stok rutin untuk evaluasi dan perencanaan pembelian</span></div>
            </div>
        </div>
    </div>

    <!-- Tabel stok menipis -->
    <% if (!"supplier".equals(role) && !menipis.isEmpty()) { %>
    <div class="table-card">
        <div class="table-card-header">
            <h4>⚠️ Daftar Stok Menipis</h4>
        </div>
        <table class="table">
            <thead>
                <tr>
                    <th>Nama Bahan</th>
                    <th>Satuan</th>
                    <th>Stok Saat Ini</th>
                    <th>Stok Minimum</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
            <% for (BahanBaku b : menipis) { %>
                <tr>
                    <td style="font-weight:600;"><%= b.getNama() %></td>
                    <td><%= b.getSatuan() %></td>
                    <td style="color:#EF4444;font-weight:700"><%= b.getStokSaatIni() %></td>
                    <td><%= b.getStokMinimum() %></td>
                    <td><span class="badge badge-danger">Menipis</span></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% } %>

</div>
</body>
</html>