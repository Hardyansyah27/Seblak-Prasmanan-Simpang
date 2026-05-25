<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.BahanBaku, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<BahanBaku> list = (List<BahanBaku>) request.getAttribute("listBahan");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Data Bahan Baku</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>📦 Data Bahan Baku</h2>
            <p>Kelola data bahan baku</p>
        </div>
        <a href="<%= ctx %>/bahanbaku?action=tambah" class="btn btn-primary">+ Tambah</a>
    </div>
    <% if ("sukses".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Data berhasil disimpan!</div>
    <% } else if ("hapus".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Data berhasil dihapus!</div>
    <% } %>
    <div class="table-card">
        <table class="table">
            <thead>
                <tr><th>No</th><th>Nama</th><th>Satuan</th><th>Kategori</th><th>Stok</th><th>Min</th><th>Status</th><th>Aksi</th></tr>
            </thead>
            <tbody>
            <% int no = 1; for (BahanBaku b : list) { %>
                <tr>
                    <td><%= no++ %></td>
                    <td><%= b.getNama() %></td>
                    <td><%= b.getSatuan() %></td>
                    <td><%= b.getKategori() %></td>
                    <td><strong><%= b.getStokSaatIni() %></strong></td>
                    <td><%= b.getStokMinimum() %></td>
                    <td>
                        <% if (b.getStokSaatIni() <= b.getStokMinimum()) { %>
                            <span class="badge badge-danger">⚠️ Menipis</span>
                        <% } else { %>
                            <span class="badge badge-success">✅ Aman</span>
                        <% } %>
                    </td>
                    <td>
                        <a href="<%= ctx %>/bahanbaku?action=edit&id=<%= b.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                        <a href="<%= ctx %>/bahanbaku?action=hapus&id=<%= b.getId() %>" class="btn btn-sm btn-danger"
                           onclick="return confirm('Hapus bahan ini?')">Hapus</a>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</div>
</body>
</html>