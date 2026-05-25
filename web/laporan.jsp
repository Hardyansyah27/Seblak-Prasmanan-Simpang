<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.StokMasukDAO, dao.StokKeluarDAO, dao.BahanBakuDAO" %>
<%@ page import="model.StokMasuk, model.StokKeluar, model.BahanBaku, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect("login.jsp"); return; }
    if (!"pemilik".equals(session.getAttribute("role"))) { response.sendRedirect("dashboard.jsp"); return; }
    List<StokMasuk> listMasuk = new StokMasukDAO().getAll();
    List<StokKeluar> listKeluar = new StokKeluarDAO().getAll();
    List<BahanBaku> listBahan = new BahanBakuDAO().getAll();
    double totalMasuk = 0, totalKeluar = 0;
    for (StokMasuk sm : listMasuk) totalMasuk += sm.getJumlah();
    for (StokKeluar sk : listKeluar) totalKeluar += sk.getJumlah();
    int stokMenuipis = new BahanBakuDAO().getStokMenuipis().size();
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Laporan Stok</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { display: flex; min-height: 100vh; }
        .main-content {
            margin-left: 260px;
            flex: 1;
            background: #f0f5ff;
            min-height: 100vh;
            padding: 36px 36px 60px;
        }

        /* Hero */
        .page-hero {
            background: linear-gradient(120deg, #1e3a8a 0%, #1d4ed8 55%, #2563eb 100%);
            border-radius: 20px;
            padding: 32px 36px;
            margin-bottom: 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(30,58,138,0.25);
        }
        .page-hero::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 220px; height: 220px;
            border-radius: 50%;
            background: rgba(255,255,255,0.06);
        }
        .page-hero::after {
            content: '';
            position: absolute;
            bottom: -60px; right: 80px;
            width: 160px; height: 160px;
            border-radius: 50%;
            background: rgba(255,255,255,0.04);
        }
        .hero-text h1 {
            font-family: 'Plus Jakarta Sans', sans-serif;
            font-size: 24px; font-weight: 800;
            color: #fff; letter-spacing: -0.4px; margin-bottom: 6px;
        }
        .hero-text p { font-size: 13.5px; color: rgba(255,255,255,0.6); }
        .btn-cetak {
            background: rgba(255,255,255,0.15);
            color: #fff;
            border: 1.5px solid rgba(255,255,255,0.3);
            padding: 10px 22px;
            border-radius: 10px;
            font-size: 13.5px; font-weight: 600;
            font-family: 'Plus Jakarta Sans', sans-serif;
            cursor: pointer;
            display: inline-flex; align-items: center; gap: 8px;
            transition: all 0.2s;
            position: relative; z-index: 1;
        }
        .btn-cetak:hover { background: rgba(255,255,255,0.25); transform: translateY(-1px); }

        /* Stat Grid */
        .stat-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 32px;
        }
        .stat-card {
            background: #fff;
            border-radius: 16px;
            padding: 26px 24px;
            border: 1px solid #e2eaf8;
            box-shadow: 0 2px 12px rgba(30,64,175,0.07);
            display: flex; align-items: flex-start; gap: 18px;
            transition: all 0.22s ease;
            position: relative; overflow: hidden;
        }
        .stat-card::after { content: ''; position: absolute; bottom: 0; left: 0; right: 0; height: 3px; }
        .stat-card.masuk::after  { background: linear-gradient(90deg, #3b82f6, #60a5fa); }
        .stat-card.keluar::after { background: linear-gradient(90deg, #6366f1, #818cf8); }
        .stat-card.tipis::after  { background: linear-gradient(90deg, #f59e0b, #fbbf24); }
        .stat-card:hover { transform: translateY(-4px); box-shadow: 0 12px 32px rgba(30,64,175,0.13); }
        .stat-icon-wrap {
            width: 52px; height: 52px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 24px; flex-shrink: 0;
        }
        .stat-card.masuk  .stat-icon-wrap { background: #dbeafe; }
        .stat-card.keluar .stat-icon-wrap { background: #e0e7ff; }
        .stat-card.tipis  .stat-icon-wrap { background: #fef3c7; }
        .stat-label { font-size: 12px; font-weight: 600; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 6px; }
        .stat-value { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 32px; font-weight: 800; letter-spacing: -1px; line-height: 1; margin-bottom: 4px; }
        .stat-card.masuk  .stat-value { color: #1d4ed8; }
        .stat-card.keluar .stat-value { color: #4f46e5; }
        .stat-card.tipis  .stat-value { color: #d97706; }
        .stat-sub { font-size: 12px; color: #94a3b8; }

        /* Section */
        .section-block {
            background: #fff;
            border-radius: 16px;
            border: 1px solid #e2eaf8;
            box-shadow: 0 2px 12px rgba(30,64,175,0.06);
            overflow: hidden;
            margin-bottom: 28px;
        }
        .section-header {
            padding: 18px 24px;
            display: flex; align-items: center; gap: 10px;
            border-bottom: 1px solid #e2eaf8;
            background: #fafcff;
        }
        .section-header-icon {
            width: 36px; height: 36px;
            border-radius: 9px;
            display: flex; align-items: center; justify-content: center;
            font-size: 17px; background: #dbeafe;
        }
        .section-title { font-family: 'Plus Jakarta Sans', sans-serif; font-size: 14.5px; font-weight: 800; color: #1e3a8a; }
        .section-count { margin-left: auto; background: #dbeafe; color: #1d4ed8; font-size: 11.5px; font-weight: 700; padding: 3px 10px; border-radius: 99px; font-family: 'Plus Jakarta Sans', sans-serif; }

        /* Table */
        .report-table { width: 100%; border-collapse: collapse; }
        .report-table thead tr { background: linear-gradient(90deg, #1e40af, #1d4ed8); }
        .report-table th { padding: 12px 18px; text-align: left; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 11px; font-weight: 700; color: rgba(255,255,255,0.8); text-transform: uppercase; letter-spacing: 0.7px; white-space: nowrap; }
        .report-table td { padding: 13px 18px; border-bottom: 1px solid #f0f5ff; font-size: 13.5px; color: #334155; vertical-align: middle; }
        .report-table tbody tr:last-child td { border-bottom: none; }
        .report-table tbody tr { transition: background 0.15s; }
        .report-table tbody tr:hover td { background: #f0f5ff; }
        .empty-row td { text-align: center; padding: 40px; color: #94a3b8; font-size: 13px; }

        .stok-num { font-family: 'Plus Jakarta Sans', sans-serif; font-weight: 700; font-size: 14px; }
        .stok-aman  { color: #16a34a; }
        .stok-tipis { color: #dc2626; }

        @media print {
            .sidebar, .btn-cetak { display: none !important; }
            .main-content { margin-left: 0 !important; padding: 20px !important; }
        }
        @media (max-width: 900px) {
            .main-content { margin-left: 0; padding: 20px; }
            .stat-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<%@ include file="includes/navbar.jsp" %>

<div class="main-content">

    <div class="page-hero">
        <div class="hero-text">
            <h1>📊 Laporan Stok Bahan Baku</h1>
            <p>Rekap lengkap stok masuk, keluar, dan kondisi bahan baku</p>
        </div>
        <a href="ExportLaporanExcel" class="btn-cetak">🖨️ Cetak Laporan</a>
    </div>

    <div class="stat-grid">
        <div class="stat-card masuk">
            <div class="stat-icon-wrap">📥</div>
            <div class="stat-info">
                <div class="stat-label">Total Stok Masuk</div>
                <div class="stat-value"><%= totalMasuk %></div>
                <div class="stat-sub">dari semua supplier</div>
            </div>
        </div>
        <div class="stat-card keluar">
            <div class="stat-icon-wrap">📤</div>
            <div class="stat-info">
                <div class="stat-label">Total Stok Keluar</div>
                <div class="stat-value"><%= totalKeluar %></div>
                <div class="stat-sub">pemakaian semua satuan</div>
            </div>
        </div>
        <div class="stat-card tipis">
            <div class="stat-icon-wrap">⚠️</div>
            <div class="stat-info">
                <div class="stat-label">Bahan Stok Menipis</div>
                <div class="stat-value"><%= stokMenuipis %></div>
                <div class="stat-sub">perlu segera restock</div>
            </div>
        </div>
    </div>

    <!-- Rekap Stok -->
    <div class="section-block">
        <div class="section-header">
            <div class="section-header-icon">📦</div>
            <div class="section-title">Rekap Stok Saat Ini</div>
            <span class="section-count"><%= listBahan.size() %> bahan</span>
        </div>
        <table class="report-table">
            <thead><tr><th>No</th><th>Nama Bahan</th><th>Satuan</th><th>Stok</th><th>Min</th><th>Status</th></tr></thead>
            <tbody>
            <% if (listBahan.isEmpty()) { %>
                <tr class="empty-row"><td colspan="6">Belum ada data bahan baku</td></tr>
            <% } else { int no = 1; for (BahanBaku b : listBahan) { boolean tipis = b.getStokSaatIni() <= b.getStokMinimum(); %>
                <tr>
                    <td style="color:#94a3b8;font-size:12px;"><%= no++ %></td>
                    <td style="font-weight:600;color:#1e293b;"><%= b.getNama() %></td>
                    <td style="color:#64748b;"><%= b.getSatuan() %></td>
                    <td><span class="stok-num <%= tipis ? "stok-tipis" : "stok-aman" %>"><%= b.getStokSaatIni() %></span></td>
                    <td style="color:#94a3b8;"><%= b.getStokMinimum() %></td>
                    <td><% if (tipis) { %><span class="badge badge-danger">⚠️ Menipis</span><% } else { %><span class="badge badge-success">✅ Aman</span><% } %></td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>

    <!-- Histori Stok Masuk -->
    <div class="section-block">
        <div class="section-header">
            <div class="section-header-icon">📥</div>
            <div class="section-title">Histori Stok Masuk</div>
            <span class="section-count"><%= listMasuk.size() %> transaksi</span>
        </div>
        <table class="report-table">
            <thead><tr><th>No</th><th>Bahan</th><th>Supplier</th><th>Jumlah</th><th>Tanggal</th><th>Keterangan</th></tr></thead>
            <tbody>
            <% if (listMasuk.isEmpty()) { %>
                <tr class="empty-row"><td colspan="6">Belum ada histori stok masuk</td></tr>
            <% } else { int no2 = 1; for (StokMasuk sm : listMasuk) { %>
                <tr>
                    <td style="color:#94a3b8;font-size:12px;"><%= no2++ %></td>
                    <td style="font-weight:600;color:#1e293b;"><%= sm.getNamaBahan() %></td>
                    <td><%= sm.getNamaSupplier() %></td>
                    <td><span class="stok-num stok-aman"><%= sm.getJumlah() %></span></td>
                    <td style="color:#64748b;font-size:13px;"><%= sm.getTanggal() %></td>
                    <td style="color:#94a3b8;font-size:13px;"><%= sm.getKeterangan() != null ? sm.getKeterangan() : "-" %></td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>

    <!-- Histori Stok Keluar -->
    <div class="section-block">
        <div class="section-header">
            <div class="section-header-icon">📤</div>
            <div class="section-title">Histori Stok Keluar</div>
            <span class="section-count"><%= listKeluar.size() %> transaksi</span>
        </div>
        <table class="report-table">
            <thead><tr><th>No</th><th>Bahan</th><th>Jumlah</th><th>Tanggal</th><th>Keterangan</th></tr></thead>
            <tbody>
            <% if (listKeluar.isEmpty()) { %>
                <tr class="empty-row"><td colspan="5">Belum ada histori stok keluar</td></tr>
            <% } else { int no3 = 1; for (StokKeluar sk : listKeluar) { %>
                <tr>
                    <td style="color:#94a3b8;font-size:12px;"><%= no3++ %></td>
                    <td style="font-weight:600;color:#1e293b;"><%= sk.getNamaBahan() %></td>
                    <td><span class="stok-num stok-tipis"><%= sk.getJumlah() %></span></td>
                    <td style="color:#64748b;font-size:13px;"><%= sk.getTanggal() %></td>
                    <td style="color:#94a3b8;font-size:13px;"><%= sk.getKeterangan() != null ? sk.getKeterangan() : "-" %></td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>

</div>
</body>
</html>