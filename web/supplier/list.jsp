<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Supplier, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<Supplier> list = (List<Supplier>) request.getAttribute("listSupplier");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Data Supplier</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>🏭 Data Supplier</h2>
            <p>Kelola data supplier bahan baku</p>
        </div>
        <a href="<%= ctx %>/supplier?action=tambah" class="btn btn-primary">+ Tambah</a>
    </div>
    <% if ("sukses".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Data supplier berhasil disimpan!</div>
    <% } else if ("hapus".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Data supplier berhasil dihapus!</div>
    <% } %>
    <div class="table-card">
        <table class="table">
            <thead>
                <tr><th>No</th><th>Nama</th><th>Telepon</th><th>Alamat</th><th>Produk Suplai</th><th>Aksi</th></tr>
            </thead>
            <tbody>
            <% int no = 1; for (Supplier s : list) { %>
                <tr>
                    <td><%= no++ %></td>
                    <td><%= s.getNama() %></td>
                    <td><%= s.getTelepon() %></td>
                    <td><%= s.getAlamat() %></td>
                    <td><%= s.getProdukSuplai() %></td>
                    <td>
                        <a href="<%= ctx %>/supplier?action=edit&id=<%= s.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                        <a href="<%= ctx %>/supplier?action=hapus&id=<%= s.getId() %>" class="btn btn-sm btn-danger"
                           onclick="return confirm('Hapus supplier ini?')">Hapus</a>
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