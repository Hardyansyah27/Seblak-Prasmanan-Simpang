<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String role2 = (String) session.getAttribute("role");
    String nama2 = (String) session.getAttribute("nama");
    String initial = (nama2 != null && nama2.length() > 0) ? String.valueOf(nama2.charAt(0)).toUpperCase() : "U";
    String ctxNav = request.getContextPath();
%>
<div class="sidebar">
    <div class="sidebar-brand">
    <div style="display:flex; justify-content:center; margin-bottom:14px;">
        <img src="<%= ctxNav %>/css/logo_mitra.png" alt="Logo"
             style="width:64px; height:64px; object-fit:contain; border-radius:10px;">
    </div>
    <h3 style="text-align:center;">Seblak Prasmanan Simpang</h3>
    <p style="text-align:center;">Sistem Manajemen Stok</p>
</div>

    <div class="sidebar-section">
        <div class="sidebar-section-label">Menu Utama</div>
        <nav class="sidebar-nav">
            <a href="<%= ctxNav %>/dashboard.jsp">
                <div class="nav-icon">🏠</div> Dashboard
            </a>
            <% if ("pemilik".equals(role2)) { %>
            <a href="<%= ctxNav %>/bahanbaku">
                <div class="nav-icon">📦</div> Bahan Baku
            </a>
            <a href="<%= ctxNav %>/supplier">
                <div class="nav-icon">🏭</div> Supplier
            </a>
            <a href="<%= ctxNav %>/daftar-user.jsp">
                <div class="nav-icon">👥</div> Kelola User
            </a>
            <a href="<%= ctxNav %>/stokmasuk">
                <div class="nav-icon">📥</div> Stok Masuk
            </a>
            <a href="<%= ctxNav %>/stokkeluar">
                <div class="nav-icon">📤</div> Stok Keluar
            </a>
            <a href="<%= ctxNav %>/pesanan">
                <div class="nav-icon">🛒</div> Pesanan
            </a>
            <a href="<%= ctxNav %>/laporan.jsp">
                <div class="nav-icon">📊</div> Laporan
            </a>
            <% } else if ("karyawan".equals(role2)) { %>
            <a href="<%= ctxNav %>/stokkeluar">
                <div class="nav-icon">📤</div> Stok Keluar
            </a>
            <a href="<%= ctxNav %>/bahanbaku">
                <div class="nav-icon">🔍</div> Cek Stok
            </a>
            <a href="<%= ctxNav %>/notifikasi.jsp">
    <div class="nav-icon">🔔</div> Notifikasi
</a>
            <% } else if ("supplier".equals(role2)) { %>
            <a href="<%= ctxNav %>/pesanan">
                <div class="nav-icon">📋</div> Pesanan Masuk
            </a>
            <a href="<%= ctxNav %>/pesanan?action=konfirmasi">
                <div class="nav-icon">✅</div> Konfirmasi
            </a>
            <a href="<%= ctxNav %>/pesanan?action=update">
                <div class="nav-icon">🚚</div> Update Status
            </a>
            <a href="<%= ctxNav %>/pesanan?action=riwayat">
                <div class="nav-icon">📜</div> Riwayat Pesanan
            </a>
            <% } %>
        </nav>
    </div>

    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar"><%= initial %></div>
            <div class="user-info">
                <div class="user-name"><%= nama2 %></div>
                <div class="user-role"><%= role2 %></div>
            </div>
        </div>
        <a href="<%= ctxNav %>/logout" class="logout-full-btn">
            🚪 Logout
        </a>
    </div>
</div>