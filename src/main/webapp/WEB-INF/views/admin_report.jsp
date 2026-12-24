<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Reports - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="container">
    <div class="flex between center mt">
        <h2 class="section-title">Sales Report</h2>
        <a href="${ctx}/admin" class="btn btn-outline btn-sm">&larr; Dashboard</a>
    </div>

    <div class="stats">
        <div class="stat"><div class="num">Rs. ${totalRevenue}</div><div class="label">Total Revenue</div></div>
        <div class="stat"><div class="num">${totalOrders}</div><div class="label">Total Orders</div></div>
        <div class="stat"><div class="num">${totalCustomers}</div><div class="label">Customers</div></div>
        <div class="stat"><div class="num">${totalProducts}</div><div class="label">Food Items</div></div>
    </div>

    <h3 class="section-title">All Orders</h3>
    <table class="table">
        <thead><tr><th>Order #</th><th>Customer ID</th><th>Total</th><th>Payment</th><th>Status</th><th>Date</th></tr></thead>
        <tbody>
        <c:forEach var="o" items="${orders}">
            <tr>
                <td>#${o.id}</td><td>${o.customerId}</td><td>Rs. ${o.total}</td>
                <td>${o.paymentMethod}</td><td><span class="badge badge-prep">${o.status}</span></td>
                <td>${o.createdAt}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <p class="muted mt">Tip: print this page (Ctrl+P) to export the report as PDF.</p>
</div>

<jsp:include page="footer.jsp"/>
