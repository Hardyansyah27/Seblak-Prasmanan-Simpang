<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.UserDAO, model.User, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect("login.jsp"); return; }
    if (!"pemilik".equals(session.getAttribute("role"))) { response.sendRedirect("dashboard.jsp"); return; }

    UserDAO dao = new UserDAO();

    // Hapus user
    if ("hapus".equals(request.getParameter("action"))) {
        int idHapus = Integer.parseInt(request.getParameter("id"));
        dao.hapusUser(idHapus);
        response.sendRedirect("daftar-user.jsp?pesan=hapus");
        return;
    }

    List<User> listUser = dao.getAll();
    String pesan = request.getParameter("pesan");
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Daftar User</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { display: flex; min-height: 100vh; }
        .main-content {
            margin-left: var(--sidebar-w);
            flex: 1;
            padding: 36px;
            background: var(--surface2);
            min-height: 100vh;
        }
    </style>
</head>
<body>
<%@ include file="includes/navbar.jsp" %>
<div class="main-content">

    <div class="page-header">
        <div class="page-header-left">
            <h2>👥 Daftar User</h2>
            <p>Kelola akun pengguna sistem</p>
        </div>
        <a href="register.jsp" class="btn btn-primary">+ Tambah User</a>
    </div>

    <% if ("hapus".equals(pesan)) { %>
        <div class="alert alert-success">✅ User berhasil dihapus!</div>
    <% } %>

    <div class="table-card">
        <div class="table-card-header">
            <h4>Total: <%= listUser.size() %> user</h4>
        </div>
        <table class="table">
            <thead>
                <tr>
                    <th>No</th>
                    <th>Nama</th>
                    <th>Username</th>
                    <th>Role</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
            <% if (listUser.isEmpty()) { %>
                <tr><td colspan="5" class="table-empty">
                    <div class="empty-icon">👤</div>
                    Belum ada user
                </td></tr>
            <% } else { int no = 1; for (User u : listUser) { %>
                <tr>
                    <td style="color:#94a3b8;"><%= no++ %></td>
                    <td style="font-weight:600;"><%= u.getNama() %></td>
                    <td><%= u.getUsername() %></td>
                    <td>
                        <% if ("pemilik".equals(u.getRole())) { %>
                            <span class="badge badge-info">👑 Pemilik</span>
                        <% } else if ("karyawan".equals(u.getRole())) { %>
                            <span class="badge badge-success">👷 Karyawan</span>
                        <% } else { %>
                            <span class="badge badge-warning">🏭 Supplier</span>
                        <% } %>
                    </td>
                    <td>
                        <a href="daftar-user.jsp?action=hapus&id=<%= u.getId() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Hapus user <%= u.getNama() %>?')">
                           🗑️ Hapus
                        </a>
                    </td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>