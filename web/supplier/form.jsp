<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Supplier" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    Supplier s = (Supplier) request.getAttribute("supplier");
    boolean isEdit = (s != null);
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title><%= isEdit ? "Edit" : "Tambah" %> Supplier</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2><%= isEdit ? "✏️ Edit" : "➕ Tambah" %> Supplier</h2>
        </div>
        <a href="<%= ctx %>/supplier" class="btn btn-secondary">← Kembali</a>
    </div>
    <form action="<%= ctx %>/supplier" method="post" class="form-card">
        <input type="hidden" name="action" value="<%= isEdit ? "edit" : "tambah" %>"/>
        <% if (isEdit) { %><input type="hidden" name="id" value="<%= s.getId() %>"/><% } %>
        <div class="form-group">
            <label>Nama Supplier</label>
            <input type="text" name="nama" class="form-control" value="<%= isEdit ? s.getNama() : "" %>" required/>
        </div>
        <div class="form-group">
            <label>Telepon</label>
            <input type="text" name="telepon" class="form-control" value="<%= isEdit ? s.getTelepon() : "" %>"/>
        </div>
        <div class="form-group">
            <label>Alamat</label>
            <textarea name="alamat" class="form-control" rows="3"><%= isEdit ? s.getAlamat() : "" %></textarea>
        </div>
        <div class="form-group">
            <label>Produk yang Disuplai</label>
            <input type="text" name="produk_suplai" class="form-control" value="<%= isEdit ? s.getProdukSuplai() : "" %>"/>
        </div>
        <button type="submit" class="btn btn-primary">💾 Simpan</button>
        <a href="<%= ctx %>/supplier" class="btn btn-secondary">Batal</a>
    </form>
</div>
</div>
</body>
</html>