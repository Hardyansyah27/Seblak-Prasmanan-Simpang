<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.UserDAO, model.User" %>
<%
    // Hanya pemilik yang boleh akses
    if (session.getAttribute("role") == null) { response.sendRedirect("login.jsp"); return; }
    if (!"pemilik".equals(session.getAttribute("role"))) { response.sendRedirect("dashboard.jsp"); return; }

    String pesan = "";
    String tipePesan = "";

    if ("POST".equals(request.getMethod())) {
        String nama     = request.getParameter("nama");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role     = request.getParameter("role");

        UserDAO dao = new UserDAO();
        if (dao.usernameExists(username)) {
            pesan = "Username sudah digunakan, coba yang lain!";
            tipePesan = "danger";
        } else {
            User u = new User(0, nama, username, password, role);
            if (dao.tambahUser(u)) {
                pesan = "User berhasil ditambahkan!";
                tipePesan = "success";
            } else {
                pesan = "Gagal menambahkan user!";
                tipePesan = "danger";
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <title>Tambah User</title>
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
            <h2>👤 Tambah User</h2>
            <p>Buat akun baru untuk pemilik, karyawan, atau supplier</p>
        </div>
        <a href="daftar-user.jsp" class="btn btn-secondary">← Daftar User</a>
    </div>

    <% if (!pesan.isEmpty()) { %>
        <div class="alert alert-<%= tipePesan %>">
            <%= tipePesan.equals("success") ? "✅" : "❌" %> <%= pesan %>
        </div>
    <% } %>

    <div class="form-card">
        <form method="post" action="register.jsp">
            <div class="form-group">
                <label>Nama Lengkap <span>*</span></label>
                <input type="text" name="nama" class="form-control" placeholder="Masukkan nama lengkap" required>
            </div>
            <div class="form-group">
                <label>Username <span>*</span></label>
                <input type="text" name="username" class="form-control" placeholder="Masukkan username" required>
                <div class="form-hint">Username harus unik, tidak boleh sama dengan yang lain</div>
            </div>
            <div class="form-group">
                <label>Password <span>*</span></label>
                <input type="password" name="password" class="form-control" placeholder="Masukkan password" required>
            </div>
            <div class="form-group">
                <label>Role <span>*</span></label>
                <select name="role" class="form-control" required>
                    <option value="">-- Pilih Role --</option>
                    <option value="pemilik">Pemilik</option>
                    <option value="karyawan">Karyawan</option>
                    <option value="supplier">Supplier</option>
                </select>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">✅ Simpan User</button>
                <a href="daftar-user.jsp" class="btn btn-secondary">Batal</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>