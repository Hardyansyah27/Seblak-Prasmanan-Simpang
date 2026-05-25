<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Pesanan, java.util.List, java.util.ArrayList" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    String role = (String) session.getAttribute("role");
    List<Pesanan> list = (List<Pesanan>) request.getAttribute("listPesanan");
    String ctx = request.getContextPath();
    String activeMenu = (String) request.getAttribute("activeMenu");
    String pageTitle  = (String) request.getAttribute("pageTitle");
    if (activeMenu == null) activeMenu = "";
    if (pageTitle  == null) pageTitle  = "Pesanan ke Supplier";
    if (list == null) list = new ArrayList<Pesanan>();

    String icon = "🛒", sub = "Kelola pesanan bahan baku";
    if ("konfirmasi".equals(activeMenu))    { icon = "✅"; sub = "Pesanan menunggu konfirmasi dari Anda"; }
    else if ("update".equals(activeMenu))   { icon = "🚚"; sub = "Update status pengiriman pesanan"; }
    else if ("riwayat".equals(activeMenu))  { icon = "📜"; sub = "Pesanan yang sudah diterima"; }
    else if ("masuk".equals(activeMenu))    { icon = "📋"; sub = "Semua pesanan masuk untuk Anda"; }

    String walink = request.getParameter("walink");
    if (walink == null) walink = "";
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title><%= pageTitle %></title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
    <style>
        body { display: flex; min-height: 100vh; }
        .main-content { margin-left: var(--sidebar-w); flex: 1; padding: 36px; background: var(--surface2); min-height: 100vh; }
        .btn-wa {
            background: #25D366;
            color: #fff;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 13.5px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
            white-space: nowrap;
            flex-shrink: 0;
        }
        .btn-wa:hover { background: #1ebe5d; transform: translateY(-1px); color: #fff; }
        .alert-wa {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 14px 18px;
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-left: 4px solid #25D366;
            border-radius: 12px;
            margin-bottom: 20px;
        }
        .alert-wa-text { font-size: 13.5px; color: #166534; font-weight: 500; }
    </style>
</head>
<body>
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">

    <div class="page-header">
        <div class="page-header-left">
            <h2><%= icon %> <%= pageTitle %></h2>
            <p><%= sub %></p>
        </div>
        <% if ("karyawan".equals(role) || "pemilik".equals(role)) { %>
            <a href="<%= ctx %>/pesanan?action=tambah" class="btn btn-primary">+ Buat Pesanan</a>
        <% } %>
    </div>

    <%-- Alert pesanan berhasil + tombol WA --%>
    <% if ("sukses".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success" style="margin-bottom:12px;">
            Pesanan berhasil dibuat!
        </div>
        <% if (!walink.isEmpty()) { %>
        <div class="alert-wa">
            <div class="alert-wa-text">
                📱 Kirim notifikasi WhatsApp ke supplier agar segera dikonfirmasi?
            </div>
            <a href="<%= walink %>" target="_blank" class="btn-wa">
                📲 Kirim WA Sekarang
            </a>
        </div>
        <% } %>
    <% } %>

    <% if ("updated".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">Status berhasil diupdate!</div>
    <% } %>

    <div style="margin-bottom:16px;">
        <span class="badge badge-info"><%= list.size() %> pesanan ditemukan</span>
    </div>

    <div class="table-card">
        <table class="table">
            <thead>
                <tr>
                    <th>No</th>
                    <th>Bahan Baku</th>
                    <% if (!"supplier".equals(role)) { %><th>Supplier</th><% } %>
                    <th>Jumlah</th>
                    <th>Tanggal</th>
                    <th>Status</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
            <% if (list.isEmpty()) { %>
                <tr>
                    <td colspan="7" class="table-empty">
                        <div class="empty-icon"><%= icon %></div>
                        <% if ("konfirmasi".equals(activeMenu)) { %>Tidak ada pesanan yang perlu dikonfirmasi
                        <% } else if ("update".equals(activeMenu)) { %>Tidak ada pesanan yang perlu diupdate
                        <% } else if ("riwayat".equals(activeMenu)) { %>Belum ada riwayat pesanan
                        <% } else { %>Belum ada pesanan<% } %>
                    </td>
                </tr>
            <% } else {
                int no = 1;
                for (Pesanan p : list) {
                    String st = p.getStatus();
                    String badgeClass = "badge-neutral";
                    String badgeLabel = st;
                    if ("menunggu".equals(st))          { badgeClass = "badge-neutral"; badgeLabel = "Menunggu"; }
                    else if ("dikonfirmasi".equals(st)) { badgeClass = "badge-warning"; badgeLabel = "Dikonfirmasi"; }
                    else if ("dikirim".equals(st))      { badgeClass = "badge-info";    badgeLabel = "Dikirim"; }
                    else if ("diterima".equals(st))     { badgeClass = "badge-success"; badgeLabel = "Diterima"; }
            %>
                <tr>
                    <td style="color:#94a3b8;"><%= no++ %></td>
                    <td style="font-weight:600;color:#1e293b;"><%= p.getNamaBahan() %></td>
                    <% if (!"supplier".equals(role)) { %>
                        <td><%= p.getNamaSupplier() %></td>
                    <% } %>
                    <td><%= p.getJumlah() %></td>
                    <td style="color:#64748b;"><%= p.getTanggalPesan() %></td>
                    <td><span class="badge <%= badgeClass %>"><%= badgeLabel %></span></td>
                    <td>
                        <% if ("supplier".equals(role)) { %>
                            <% if ("menunggu".equals(st)) { %>
                                <a href="<%= ctx %>/pesanan?action=updateStatus&id=<%= p.getId() %>&status=dikonfirmasi&from=masuk"
                                   class="btn btn-sm btn-primary"
                                   onclick="return confirm('Konfirmasi pesanan ini?')">Konfirmasi</a>
                            <% } else if ("dikonfirmasi".equals(st)) { %>
                                <a href="<%= ctx %>/pesanan?action=updateStatus&id=<%= p.getId() %>&status=dikirim&from=update"
                                   class="btn btn-sm btn-warning"
                                   onclick="return confirm('Tandai sebagai dikirim?')">Kirim</a>
                            <% } else if ("dikirim".equals(st)) { %>
                                <a href="<%= ctx %>/pesanan?action=updateStatus&id=<%= p.getId() %>&status=diterima&from=riwayat"
                                   class="btn btn-sm btn-success"
                                   onclick="return confirm('Tandai sebagai diterima?')">Diterima</a>
                            <% } else { %>
                                <span style="color:#94a3b8;font-size:12px;">Selesai</span>
                            <% } %>
                        <% } else if ("pemilik".equals(role)) { %>
                            <% if ("dikirim".equals(st)) { %>
                                <a href="<%= ctx %>/pesanan?action=updateStatus&id=<%= p.getId() %>&status=diterima"
                                   class="btn btn-sm btn-success"
                                   onclick="return confirm('Tandai pesanan diterima?')">Terima</a>
                            <% } else { %>
                                <span style="color:#94a3b8;font-size:12px;">—</span>
                            <% } %>
                        <% } else { %>
                            <span style="color:#94a3b8;font-size:12px;">—</span>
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