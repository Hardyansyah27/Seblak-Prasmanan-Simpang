<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.StokMasuk, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<StokMasuk> list = (List<StokMasuk>) request.getAttribute("listStokMasuk");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Stok Masuk</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>📥 Stok Masuk</h2>
            <p>Riwayat penerimaan bahan baku</p>
        </div>
        <a href="<%= ctx %>/stokmasuk?action=tambah" class="btn btn-primary">+ Tambah</a>
    </div>
    <% if ("sukses".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Stok masuk berhasil dicatat!</div>
    <% } %>
    <div class="table-card">
        <table class="table">
            <thead>
                <tr><th>No</th><th>Bahan Baku</th><th>Supplier</th><th>Jumlah</th><th>Tanggal</th><th>Keterangan</th></tr>
            </thead>
            <tbody>
            <% int no = 1; for (StokMasuk sm : list) { %>
                <tr>
                    <td><%= no++ %></td>
                    <td><%= sm.getNamaBahan() %></td>
                    <td><%= sm.getNamaSupplier() %></td>
                    <td><strong><%= sm.getJumlah() %></strong></td>
                    <td><%= sm.getTanggal() %></td>
                    <td><%= sm.getKeterangan() %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</div>
</body>
</html>