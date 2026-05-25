<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Seblak Prasmanan Simpang</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="login-body">
<div class="login-box">
    <div style="display:flex; justify-content:center; margin-bottom:18px;">
        <img src="<%= request.getContextPath() %>/css/logo_mitra.png" alt="Logo"
             style="width:1200px; height:120px; object-fit:contain; border-radius:12px;">
    </div>
    <h2>Seblak Prasmanan Simpang</h2>
    <p class="subtitle">Sistem Informasi Manajemen Stok Bahan Baku</p>
    <% if ("1".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger">Username atau password salah!</div>
    <% } %>
    <div class="form-group">
        <label>Username</label>
        <form action="login" method="post">
            <input type="text" name="username" class="form-control" placeholder="Masukkan username" required/>
            <br><br>
            <label>Password</label>
            <input type="password" name="password" class="form-control" placeholder="Masukkan password" required/>
            <br><br>
            <button type="submit" class="btn btn-primary" style="width:100%">Login</button>
        </form>
    </div>
</div>
</body>
</html>