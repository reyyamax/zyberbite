<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Order Confirmed - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/success.css">

<%-- auto-refresh until the order is delivered (live tracking, demo) --%>
<c:if test="${order.status != 'DELIVERED' && order.status != 'CANCELLED'}">
    <meta http-equiv="refresh" content="15">
</c:if>

<%-- compute progress step --%>
<c:set var="step" value="0"/>
<c:if test="${order.status == 'PAID' || order.status == 'PREPARING'}"><c:set var="step" value="1"/></c:if>
<c:if test="${order.status == 'OUT_FOR_DELIVERY'}"><c:set var="step" value="2"/></c:if>
<c:if test="${order.status == 'DELIVERED'}"><c:set var="step" value="3"/></c:if>

<div class="scpg">
    <div class="container" style="display:flex;justify-content:center">
        <div class="sc-card">

            <div class="sc-top">
                <div class="sc-check">✓</div>
                <h1>Order Confirmed!</h1>
                <p>Thank you for ordering with ZyberBite 🍔</p>
            </div>

            <div class="sc-body">

                <!-- live status banner -->
                <div class="sc-status">
                    <div class="si">
                        <c:choose>
                            <c:when test="${order.status == 'DELIVERED'}">📦</c:when>
                            <c:when test="${order.status == 'OUT_FOR_DELIVERY'}">🛵</c:when>
                            <c:otherwise>👨‍🍳</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="stext">
                        <c:choose>
                            <c:when test="${order.status == 'DELIVERED'}"><b>Delivered!</b><span>Enjoy your meal 😋</span></c:when>
                            <c:when test="${order.status == 'OUT_FOR_DELIVERY'}"><b>Out for delivery</b><span>Your rider is on the way</span></c:when>
                            <c:otherwise><b>Preparing your order</b><span>The kitchen is cooking it fresh</span></c:otherwise>
                        </c:choose>
                    </div>
                    <div class="eta">
                        <c:choose>
                            <c:when test="${order.status == 'DELIVERED'}"><div class="n">🎉</div><div class="l">Complete</div></c:when>
                            <c:otherwise><div class="n">~2 min</div><div class="l">Est. delivery</div></c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- tracker -->
                <div class="sc-track">
                    <div class="sc-node ${step >= 0 ? 'on' : ''}"><span class="seg"></span><div class="dot">🧾</div>Placed</div>
                    <div class="sc-node ${step >= 1 ? 'on' : ''}"><span class="seg"></span><div class="dot">👨‍🍳</div>Preparing</div>
                    <div class="sc-node ${step >= 2 ? 'on' : ''}"><span class="seg"></span><div class="dot">🛵</div>On the way</div>
                    <div class="sc-node ${step >= 3 ? 'on' : ''}"><div class="dot">📦</div>Delivered</div>
                </div>

                <!-- details -->
                <div class="sc-rows">
                    <div class="sc-row"><span class="k">Order ID</span><span class="v">#${order.id}</span></div>
                    <div class="sc-row"><span class="k">Payment</span><span class="v">${order.paymentMethod == 'COD' ? 'Cash on Delivery' : 'Card'}</span></div>
                    <div class="sc-row"><span class="k">Delivery Address</span><span class="v">${order.address}</span></div>
                    <div class="sc-row"><span class="k">Total</span><span class="v price">Rs. ${order.total}</span></div>
                </div>

                <div class="sc-actions">
                    <a href="${ctx}/receipt?orderId=${order.id}" class="ghost">🧾 View Receipt</a>
                    <a href="${ctx}/orders" class="ghost">📦 My Orders</a>
                    <a href="${ctx}/home" class="primary">🍽️ Order More</a>
                </div>

                <c:if test="${order.status != 'DELIVERED' && order.status != 'CANCELLED'}">
                    <div class="sc-live"><span class="dotpulse"></span>Live tracking — this page updates automatically</div>
                </c:if>

            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>
