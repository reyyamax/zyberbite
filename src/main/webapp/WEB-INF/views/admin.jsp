<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Admin Dashboard - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/admin.css">

<div class="admin">
    <div class="admin-shell">
        <div class="container">

            <!-- ===== Header ===== -->
            <div class="admin-head">
                <div class="htitle">
                    <h1>👋 Admin Dashboard</h1>
                    <p>Manage your menu, view performance, and keep ZyberBite running.</p>
                </div>
                <div class="admin-actions">
                    <a href="${ctx}/admin/report" class="a-btn ghost">📊 Reports</a>
                    <a href="${ctx}/admin/users" class="a-btn ghost">👥 Users</a>
                    <a href="${ctx}/home" class="a-btn primary">🏠 View Site</a>
                </div>
            </div>

            <!-- ===== KPI cards ===== -->
            <div class="kpis">
                <div class="kpi rev">
                    <div class="ico">💰</div>
                    <div><div class="num">Rs. ${totalRevenue}</div><div class="label">Total Revenue</div></div>
                    <div class="spark">💵</div>
                </div>
                <div class="kpi ord">
                    <div class="ico">🧾</div>
                    <div><div class="num">${totalOrders}</div><div class="label">Total Orders</div></div>
                    <div class="spark">📦</div>
                </div>
                <div class="kpi prod">
                    <div class="ico">🍔</div>
                    <div><div class="num">${totalProducts}</div><div class="label">Food Items</div></div>
                    <div class="spark">🍕</div>
                </div>
                <div class="kpi cust">
                    <div class="ico">⭐</div>
                    <div><div class="num">4.8</div><div class="label">Avg. Rating</div></div>
                    <div class="spark">🌟</div>
                </div>
            </div>

            <!-- ===== Manage Categories ===== -->
            <div class="card" id="categories" style="margin-bottom:22px">
                <div class="card-h"><div class="ci">🏷️</div><h3>Manage Categories</h3>
                    <span class="count-pill" style="margin-left:auto">${fn:length(categories)} categories</span>
                </div>
                <div class="card-b">
                    <!-- add category (inline) -->
                    <form method="post" action="${ctx}/admin/add-category"
                          style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:16px">
                        <input type="text" name="name" placeholder="New category name (e.g. Salads)" required
                               style="flex:1;min-width:200px;padding:11px 13px;border:1.6px solid var(--line);border-radius:11px;font-size:.92rem;background:var(--cream);font-family:inherit">
                        <button type="submit" class="a-btn primary">＋ Add Category</button>
                    </form>

                    <!-- category chips -->
                    <c:choose>
                        <c:when test="${empty categories}">
                            <p style="color:var(--muted);font-size:.9rem">No categories yet. Add one above.</p>
                        </c:when>
                        <c:otherwise>
                            <div style="display:flex;gap:10px;flex-wrap:wrap">
                                <c:forEach var="cat" items="${categories}">
                                    <div style="display:flex;align-items:center;gap:8px;background:#eef2ff;color:#4338ca;
                                        padding:8px 8px 8px 14px;border-radius:99px;font-weight:700;font-size:.85rem">
                                            ${cat.name}
                                        <form method="post" action="${ctx}/admin/delete-category" style="display:inline"
                                              onsubmit="return confirm('Delete category \'${cat.name}\'? Items in it will keep working but lose this category.')">
                                            <input type="hidden" name="id" value="${cat.id}">
                                            <button title="Delete" style="border:none;cursor:pointer;background:#fff;color:#b91c1c;
                                            width:22px;height:22px;border-radius:50%;font-weight:800;line-height:1;font-size:.8rem">✕</button>
                                        </form>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- ===== Grid: Add form + Product list ===== -->
            <div class="admin-grid">

                <!-- Add Food Item -->
                <div class="card">
                    <div class="card-h"><div class="ci">➕</div><h3>Add Food Item</h3></div>
                    <div class="card-b">
                        <form method="post" action="${ctx}/admin/add-item" enctype="multipart/form-data" id="addForm">
                            <div class="fg">
                                <label>Item Name</label>
                                <input type="text" name="name" placeholder="e.g. Veggie Supreme Pizza" required>
                            </div>
                            <div class="fg">
                                <label>Description</label>
                                <textarea name="description" rows="2" placeholder="Short tasty description..."></textarea>
                            </div>
                            <div class="fg-row">
                                <div class="fg">
                                    <label>Price (Rs.)</label>
                                    <input type="number" name="price" step="0.01" min="0" placeholder="0.00" required>
                                </div>
                                <div class="fg">
                                    <label>Category</label>
                                    <select name="categoryId" required>
                                        <option value="">-- select category --</option>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                            <div class="fg">
                                <label>Image</label>
                                <label class="dropzone" id="dropzone">
                                    <div class="dz-ico">🖼️</div>
                                    <div class="dz-txt"><b>Click to upload</b> a food photo<br>PNG / JPG (max 5MB)</div>
                                    <input type="file" name="image" accept="image/*" id="imgInput">
                                    <div class="dz-preview" id="dzPreview"><img id="dzImg" alt="preview"></div>
                                </label>
                            </div>
                            <button type="submit" class="submit-btn">＋ Add Item</button>
                        </form>
                    </div>
                </div>

                <!-- Product list -->
                <div class="card">
                    <div class="card-h"><div class="ci">📋</div><h3>All Food Items</h3>
                        <span class="count-pill" style="margin-left:auto">${totalProducts} items</span>
                    </div>
                    <div class="toolbar">
                        <input type="text" id="searchBox" placeholder="🔍 Search items by name..." onkeyup="filterRows()">
                    </div>

                    <c:choose>
                        <c:when test="${empty items}">
                            <div class="empty"><div class="ei">🍽️</div><h3>No food items yet</h3>
                                <p>Add your first item using the form on the left.</p></div>
                        </c:when>
                        <c:otherwise>
                            <div style="overflow-x:auto">
                                <table class="tbl" id="itemTable">
                                    <thead><tr>
                                        <th>Item</th><th>Category</th><th>Price</th><th>Status</th><th style="text-align:right">Action</th>
                                    </tr></thead>
                                    <tbody>
                                    <c:forEach var="f" items="${items}">
                                        <tr>
                                            <td>
                                                <div style="display:flex;align-items:center;gap:12px">
                                                    <img class="pimg" src="${ctx}/${f.imagePath}" alt="${f.name}" loading="lazy"
                                                         onerror="if(!this.dataset.f){this.dataset.f=1;this.src='${ctx}/assets/uploads/sample.jpg';}">
                                                    <div>
                                                        <div class="pname">${f.name}</div>
                                                        <div class="pid">#${f.id}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty f.categoryName}"><span class="cat-tag">${f.categoryName}</span></c:when>
                                                    <c:otherwise><span style="color:#bdb3a9">—</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="price">Rs. ${f.price}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${f.available}"><span class="badge yes">Available</span></c:when>
                                                    <c:otherwise><span class="badge no">Hidden</span></c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align:right">
                                                <form method="post" action="${ctx}/admin/delete-item" style="display:inline"
                                                      onsubmit="return confirm('Delete \'${f.name}\'?')">
                                                    <input type="hidden" name="id" value="${f.id}">
                                                    <button class="del-btn">🗑 Delete</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>
    </div>
</div>

<div id="aToast"></div>

<script>
    // image preview in dropzone
    var imgInput = document.getElementById('imgInput');
    if (imgInput) {
        imgInput.addEventListener('change', function(){
            var f = this.files && this.files[0];
            if (!f) return;
            if (f.size > 5 * 1024 * 1024) { showToast('Image too large (max 5MB)'); this.value=''; return; }
            var url = URL.createObjectURL(f);
            document.getElementById('dzImg').src = url;
            document.getElementById('dzPreview').style.display = 'block';
        });
    }
    // live search filter on the table
    function filterRows(){
        var q = document.getElementById('searchBox').value.toLowerCase();
        var rows = document.querySelectorAll('#itemTable tbody tr');
        rows.forEach(function(r){
            r.style.display = r.textContent.toLowerCase().indexOf(q) > -1 ? '' : 'none';
        });
    }
    function showToast(m){
        var t = document.getElementById('aToast');
        t.textContent = m; t.style.opacity = '1';
        clearTimeout(window.__t); window.__t = setTimeout(function(){t.style.opacity='0';}, 2200);
    }
</script>

<jsp:include page="footer.jsp"/>
