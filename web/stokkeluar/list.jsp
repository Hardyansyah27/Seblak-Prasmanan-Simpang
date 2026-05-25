<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.StokKeluar, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<StokKeluar> list = (List<StokKeluar>) request.getAttribute("listStokKeluar");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Stok Keluar</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>📤 Stok Keluar</h2>
            <p>Riwayat pemakaian bahan baku</p>
        </div>
        <a href="<%= ctx %>/stokkeluar?action=tambah" class="btn btn-primary">+ Tambah</a>
    </div>
    <% if ("sukses".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Stok keluar berhasil dicatat!</div>
    <% } %>
    <div class="table-card">
        <table class="table">
            <thead>
                <tr><th>No</th><th>Bahan Baku</th><th>Jumlah</th><th>Tanggal</th><th>Keterangan</th></tr>
            </thead>
            <tbody>
            <% int no = 1; for (StokKeluar sk : list) { %>
                <tr>
                    <td><%= no++ %></td>
                    <td><%= sk.getNamaBahan() %></td>
                    <td><strong><%= sk.getJumlah() %></strong></td>
                    <td><%= sk.getTanggal() %></td>
                    <td><%= sk.getKeterangan() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</div>
</body>
</html>