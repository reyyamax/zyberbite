<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="My Orders - ZyberBite" scope="request"/>
<c:set var="pageCss" value="/assets/css/orders.css" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="ordpg">
    <div class="container">

        <div class="ord-head">
            <h1>📦 My Orders</h1>
            <c:if test="${not empty orders}"><span class="pill">${fn:length(orders)} order(s)</span></c:if>
        </div>
        <p class="ord-sub">Track your orders and view your order history.</p>

        <c:choose>
            <%-- ===== EMPTY ===== --%>
            <c:when test="${empty orders}">
                <div class="ord-empty">
                    <div class="ei">🧾</div>
                    <h2>No orders yet</h2>
                    <p>When you place an order, it'll show up here.</p>
                    <a href="${ctx}/home" class="browse-btn">🍽️ Browse Menu</a>
                </div>
            </c:when>

            <%-- ===== ORDER LIST ===== --%>
            <c:otherwise>
                <div class="ord-list">
                    <c:forEach var="o" items="${orders}">
                        <div class="ord-card">

                            <!-- header -->
                            <div class="ord-top">
                                <div>
                                    <div class="ord-id">Order #${o.id}</div>
                                    <div class="ord-date">${o.createdAt}</div>
                                </div>
                                <div class="right">
                                <span class="pay-tag">
                                        ${o.paymentMethod == 'COD' ? '💵 Cash on Delivery' : '💳 Card'}
                                </span>
                                    <span class="st-badge st-${o.status}">
                                    <c:choose>
                                        <c:when test="${o.status == 'PENDING'}">⏳ Pending</c:when>
                                        <c:when test="${o.status == 'PAID'}">✅ Paid</c:when>
                                        <c:when test="${o.status == 'PREPARING'}">👨‍🍳 Preparing</c:when>
                                        <c:when test="${o.status == 'OUT_FOR_DELIVERY'}">🛵 On the way</c:when>
                                        <c:when test="${o.status == 'DELIVERED'}">📦 Delivered</c:when>
                                        <c:when test="${o.status == 'CANCELLED'}">✕ Cancelled</c:when>
                                        <c:otherwise>${o.status}</c:otherwise>
                                    </c:choose>
                                </span>
                                </div>
                            </div>

                            <!-- progress tracker (hidden if cancelled) -->
                            <c:if test="${o.status != 'CANCELLED'}">
                                <c:set var="step" value="0"/>
                                <c:if test="${o.status == 'PAID' || o.status == 'PREPARING'}"><c:set var="step" value="1"/></c:if>
                                <c:if test="${o.status == 'OUT_FOR_DELIVERY'}"><c:set var="step" value="2"/></c:if>
                                <c:if test="${o.status == 'DELIVERED'}"><c:set var="step" value="3"/></c:if>
                                <div class="track">
                                    <div class="node ${step >= 0 ? 'on' : ''}"><span class="seg"></span><div class="dot">🧾</div>Placed</div>
                                    <div class="node ${step >= 1 ? 'on' : ''}"><span class="seg"></span><div class="dot">👨‍🍳</div>Preparing</div>
                                    <div class="node ${step >= 2 ? 'on' : ''}"><span class="seg"></span><div class="dot">🛵</div>On the way</div>
                                    <div class="node ${step >= 3 ? 'on' : ''}"><div class="dot">📦</div>Delivered</div>
                                </div>
                            </c:if>

                            <!-- items -->
                            <div class="ord-items">
                                <c:forEach var="it" items="${o.items}">
                                    <div class="ord-row">
                                        <div class="nm"><b>${it.quantity}×</b> ${it.itemName}</div>
                                        <div class="vv">Rs. ${it.lineTotal}</div>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty o.items}">
                                    <div class="ord-row"><div class="nm" style="color:#bdb3a9">No item details available</div></div>
                                </c:if>
                            </div>

                            <!-- footer -->
                            <div class="ord-foot">
                                <div class="ord-addr">
                                    <c:if test="${not empty o.address}">📍 <b>Deliver to:</b> ${o.address}</c:if>
                                </div>
                                <div style="display:flex;align-items:center;gap:14px">
                                    <a href="${ctx}/receipt?orderId=${o.id}"
                                       style="font-weight:700;font-size:.85rem;color:var(--o);text-decoration:none;
                                          border:1.5px solid var(--o);padding:7px 14px;border-radius:9px">🧾 Receipt</a>
                                    <div class="ord-total">Total: <span class="v">Rs. ${o.total}</span></div>
                                </div>
                            </div>

                        </div>
                    </c:forEach>
                </div>

                <div style="text-align:center;margin-top:26px">
                    <a href="${ctx}/home" class="browse-btn">🍽️ Order Again</a>
                </div>
            </c:otherwise>
        </c:choose>

    </div>
</div>

<jsp:include page="footer.jsp"/>
