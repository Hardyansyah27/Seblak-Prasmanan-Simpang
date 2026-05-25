<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.BahanBakuDAO, java.util.List, model.BahanBaku" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    String ctx = request.getContextPath();
    BahanBakuDAO dao = new BahanBakuDAO();
    List<BahanBaku> semuaBahan = dao.getAll();
    List<BahanBaku> menipis = dao.getStokMenuipis();
    int totalAman = semuaBahan.size() - menipis.size();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Notifikasi Stok</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
    <style>
        .notif-header {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border-radius: 16px;
            padding: 28px 32px;
            color: white;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 20px;
            box-shadow: 0 8px 24px rgba(245,158,11,0.3);
        }
        .notif-header-icon {
            width: 64px; height: 64px;
            background: rgba(255,255,255,0.2);
            border-radius: 16px;
            display: flex; align-items: center; justify-content: center;
            font-size: 30px; flex-shrink: 0;
        }
        .notif-header h2 { font-size: 22px; font-weight: 800; margin-bottom: 4px; }
        .notif-header p  { font-size: 13.5px; opacity: 0.85; }

        .notif-summary {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 28px;
        }
        .notif-summary-card {
            background: white;
            border-radius: 14px;
            padding: 22px;
            text-align: center;
            border: 1px solid var(--border);
            box-shadow: var(--shadow-sm);
            transition: var(--transition);
        }
        .notif-summary-card:hover { transform: translateY(-3px); box-shadow: var(--shadow-md); }
        .notif-summary-card .icon { font-size: 32px; margin-bottom: 10px; }
        .notif-summary-card h3 { font-size: 32px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; }
        .notif-summary-card p  { font-size: 12px; color: var(--text-3); font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; margin-top: 4px; }
        .notif-summary-card.danger  h3 { color: #dc2626; }
        .notif-summary-card.success h3 { color: #16a34a; }
        .notif-summary-card.info    h3 { color: var(--blue-600); }

        .notif-empty {
            text-align: center; padding: 60px 20px;
            background: white; border-radius: 16px;
            border: 1px solid var(--border);
        }
        .notif-empty .empty-icon { font-size: 56px; margin-bottom: 16px; }
        .notif-empty h3 { font-size: 18px; font-weight: 700; color: #16a34a; margin-bottom: 8px; }
        .notif-empty p  { color: var(--text-3); font-size: 14px; }

        .notif-item {
            display: flex;
            align-items: center;
            gap: 16px;
            padding: 18px 20px;
            border-bottom: 1px solid var(--border);
            transition: background 0.15s;
        }
        .notif-item:last-child { border-bottom: none; }
        .notif-item:hover { background: #fffbeb; }
        .notif-item-icon {
            width: 46px; height: 46px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 20px; flex-shrink: 0;
        }
        .notif-item-icon.critical { background: #fee2e2; }
        .notif-item-icon.warning  { background: #fef3c7; }
        .notif-item-info { flex: 1; }
        .notif-item-info h4 { font-size: 14px; font-weight: 700; color: var(--text); margin-bottom: 3px; }
        .notif-item-info p  { font-size: 12.5px; color: var(--text-2); }
        .notif-item-stat { text-align: right; flex-shrink: 0; }
        .notif-item-stat .stok-val { font-size: 20px; font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; }
        .notif-item-stat .stok-val.critical { color: #dc2626; }
        .notif-item-stat .stok-val.warning  { color: #d97706; }
        .notif-item-stat .stok-min { font-size: 11px; color: var(--text-3); margin-top: 2px; }
        .notif-item-stat .stok-bar {
            width: 80px; height: 6px;
            background: #e5e7eb; border-radius: 99px;
            margin-top: 6px; overflow: hidden;
        }
        .notif-item-stat .stok-bar-fill {
            height: 100%; border-radius: 99px;
            background: linear-gradient(90deg, #ef4444, #f59e0b);
        }

        .section-label {
            font-size: 11px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 1px;
            color: var(--text-3);
            padding: 14px 20px 10px;
            border-bottom: 1px solid var(--border);
            background: var(--surface3);
        }

        .refresh-btn {
            display: flex; align-items: center; gap: 6px;
            font-size: 12.5px; color: var(--text-3);
            background: none; border: none; cursor: pointer;
            padding: 4px 8px; border-radius: 6px;
            transition: all 0.2s;
        }
        .refresh-btn:hover { background: var(--surface3); color: var(--blue-600); }
    </style>
</head>
<body>
<div class="app-layout">
    <%@ include file="includes/navbar.jsp" %>
    <div class="main-content">

        <!-- Header -->
        <div class="notif-header">
            <div class="notif-header-icon">🔔</div>
            <div>
                <h2>Notifikasi Stok Bahan Baku</h2>
                <p>Pantau kondisi stok secara real-time dan ambil tindakan sebelum kehabisan</p>
            </div>
        </div>

        <!-- Summary Cards -->
        <div class="notif-summary">
            <div class="notif-summary-card danger">
                <div class="icon">⚠️</div>
                <h3><%= menipis.size() %></h3>
                <p>Stok Menipis</p>
            </div>
            <div class="notif-summary-card success">
                <div class="icon">✅</div>
                <h3><%= totalAman %></h3>
                <p>Stok Aman</p>
            </div>
            <div class="notif-summary-card info">
                <div class="icon">📦</div>
                <h3><%= semuaBahan.size() %></h3>
                <p>Total Bahan</p>
            </div>
        </div>

        <!-- Notifikasi List -->
        <div class="table-card">
            <div class="table-card-header" style="justify-content:space-between">
                <h4>
                    <% if (menipis.isEmpty()) { %>
                        ✅ Semua Stok Aman
                    <% } else { %>
                        ⚠️ <%= menipis.size() %> Bahan Perlu Perhatian
                    <% } %>
                </h4>
                <button class="refresh-btn" onclick="window.location.reload()">
                    🔄 Refresh
                </button>
            </div>

            <% if (menipis.isEmpty()) { %>
            <div class="notif-empty">
                <div class="empty-icon">🎉</div>
                <h3>Semua stok dalam kondisi aman!</h3>
                <p>Tidak ada bahan baku yang perlu direstok saat ini.</p>
            </div>
            <% } else { %>

            <div class="section-label">Daftar Bahan Baku yang Perlu Direstok</div>

            <% for (BahanBaku b : menipis) {
                double persen = (b.getStokMinimum() > 0) ? (b.getStokSaatIni() / b.getStokMinimum()) * 100 : 0;
                if (persen > 100) persen = 100;
                boolean isCritical = b.getStokSaatIni() == 0;
                String levelClass = isCritical ? "critical" : "warning";
                String levelIcon  = isCritical ? "🚨" : "⚠️";
                String levelText  = isCritical ? "Habis!" : "Menipis";
            %>
            <div class="notif-item">
                <div class="notif-item-icon <%= levelClass %>"><%= levelIcon %></div>
                <div class="notif-item-info">
                    <h4><%= b.getNama() %></h4>
                    <p>
                        Satuan: <strong><%= b.getSatuan() %></strong> &nbsp;|&nbsp;
                        Kategori: <strong><%= b.getKategori() != null ? b.getKategori() : "-" %></strong> &nbsp;|&nbsp;
                        <span style="color:<%= isCritical ? "#dc2626" : "#d97706" %>;font-weight:600"><%= levelText %></span>
                    </p>
                </div>
                <div class="notif-item-stat">
                    <div class="stok-val <%= levelClass %>"><%= b.getStokSaatIni() %></div>
                    <div class="stok-min">Min: <%= b.getStokMinimum() %> <%= b.getSatuan() %></div>
                    <div class="stok-bar">
                        <div class="stok-bar-fill" style="width:<%= Math.min(persen, 100) %>%"></div>
                    </div>
                </div>
            </div>
            <% } %>

            <div style="padding:16px 20px;background:var(--surface3);border-top:1px solid var(--border);border-radius:0 0 16px 16px;">
                <a href="<%= ctx %>/pesanan?action=tambah" class="btn btn-warning btn-sm">
                    🛒 Buat Pesanan Restock
                </a>
                <a href="<%= ctx %>/bahanbaku" class="btn btn-secondary btn-sm" style="margin-left:8px">
                    📦 Lihat Semua Bahan
                </a>
            </div>

            <% } %>
        </div>

    </div>
</div>
</body>
</html>