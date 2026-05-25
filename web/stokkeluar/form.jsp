<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.BahanBaku, java.util.List" %>
<%
    if (session.getAttribute("role") == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<BahanBaku> listBahan = (List<BahanBaku>) request.getAttribute("listBahan");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head><title>Tambah Stok Keluar</title><link rel="stylesheet" href="<%= ctx %>/css/style.css"></head>
<body>
<div class="app-layout">
<%@ include file="../includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <div class="page-header-left">
            <h2>➕ Tambah Stok Keluar</h2>
        </div>
        <a href="<%= ctx %>/stokkeluar" class="btn btn-secondary">← Kembali</a>
    </div>
    <form action="<%= ctx %>/stokkeluar" method="post" class="form-card">
        <input type="hidden" name="action" value="tambah"/>
        <div class="form-group">
            <label>Bahan Baku</label>
            <select name="id_bahan" class="form-control" required>
                <option value="">-- Pilih Bahan --</option>
                <% for (BahanBaku b : listBahan) { %>
                    <option value="<%= b.getId() %>"><%= b.getNama() %> (Stok: <%= b.getStokSaatIni() %> <%= b.getSatuan() %>)</option>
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
        <a href="<%= ctx %>/stokkeluar" class="btn btn-secondary">Batal</a>
    </form>
</div>
</div>
</body>
</html>