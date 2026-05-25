<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.BahanBaku, model.Supplier, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<BahanBaku> listBahan = (List<BahanBaku>) request.getAttribute("listBahan");
    List<Supplier> listSupplier = (List<Supplier>) request.getAttribute("listSupplier");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Tambah Stok Masuk</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>➕ Tambah Stok Masuk</h2>
        </div>
        <a href="<%= ctx %>/stokmasuk" class="btn btn-secondary">← Kembali</a>
    </div>
    <form action="<%= ctx %>/stokmasuk" method="post" class="form-card">
        <input type="hidden" name="action" value="tambah"/>
        <div class="form-group">
            <label>Bahan Baku</label>
            <select name="id_bahan" class="form-control" required>
                <option value="">-- Pilih Bahan --</option>
                <% for (BahanBaku b : listBahan) { %>
                    <option value="<%= b.getId() %>"><%= b.getNama() %> (<%= b.getSatuan() %>)</option>
                <% } %>
            </select>
        </div>
        <div class="form-group">
            <label>Supplier</label>
            <select name="id_supplier" class="form-control" required>
                <option value="">-- Pilih Supplier --</option>
                <% for (Supplier s : listSupplier) { %>
                    <option value="<%= s.getId() %>"><%= s.getNama() %></option>
                <% } %>
            </select>
        </div>
        <div class="form-group">
            <label>Jumlah</label>
            <input type="number" step="0.01" name="jumlah" class="form-control" required/>
        </div>
        <div class="form-group">
            <label>Tanggal</label>
            <input type="date" name="tanggal" class="form-control" required/>
        </div>
        <div class="form-group">
            <label>Keterangan</label>
            <textarea name="keterangan" class="form-control" rows="3"></textarea>
        </div>
        <button type="submit" class="btn btn-primary">💾 Simpan</button>
        <a href="<%= ctx %>/stokmasuk" class="btn btn-secondary">Batal</a>
    </form>
</div>
</div>
</body>
</html>