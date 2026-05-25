<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.BahanBaku, model.Supplier, dao.SupplierDAO, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    BahanBaku bahan = (BahanBaku) request.getAttribute("bahan");
    boolean isEdit = (bahan != null);
    List<Supplier> suppliers = (List<Supplier>) request.getAttribute("listSupplier");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title><%= isEdit ? "Edit" : "Tambah" %> Bahan Baku</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2><%= isEdit ? "✏️ Edit" : "➕ Tambah" %> Bahan Baku</h2>
        </div>
        <a href="<%= ctx %>/bahanbaku" class="btn btn-secondary">← Kembali</a>
    </div>
    <form action="<%= ctx %>/bahanbaku" method="post" class="form-card">
        <input type="hidden" name="action" value="<%= isEdit ? "edit" : "tambah" %>"/>
        <% if (isEdit) { %><input type="hidden" name="id" value="<%= bahan.getId() %>"/><% } %>
        <div class="form-group">
            <label>Nama Bahan Baku</label>
            <input type="text" name="nama" class="form-control" value="<%= isEdit ? bahan.getNama() : "" %>" required/>
        </div>
        <div class="form-group">
            <label>Satuan</label>
            <input type="text" name="satuan" class="form-control" placeholder="kg, liter, pcs..." value="<%= isEdit ? bahan.getSatuan() : "" %>" required/>
        </div>
        <div class="form-group">
            <label>Kategori</label>
            <input type="text" name="kategori" class="form-control" value="<%= isEdit ? bahan.getKategori() : "" %>"/>
        </div>
        <div class="form-group">
            <label>Stok Minimum</label>
            <input type="number" step="0.01" name="stok_minimum" class="form-control" value="<%= isEdit ? bahan.getStokMinimum() : "0" %>" required/>
        </div>
        <div class="form-group">
            <label>Supplier</label>
            <select name="id_supplier" class="form-control">
                <option value="">-- Pilih Supplier --</option>
                <% for (Supplier s : suppliers) { %>
                    <option value="<%= s.getId() %>" <%= (isEdit && bahan.getIdSupplier()==s.getId()) ? "selected" : "" %>><%= s.getNama() %></option>
                <% } %>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">💾 Simpan</button>
        <a href="<%= ctx %>/bahanbaku" class="btn btn-secondary">Batal</a>
    </form>
</div>
</div>
</body>
</html>