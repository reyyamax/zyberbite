<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Your Cart - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/cart.css">

<div class="cartpg">
    <div class="container">

        <div class="cart-head">
            <h1>🛒 Your Cart</h1>
            <c:if test="${not empty cartItems}">
                <span class="pill">${fn:length(cartItems)} item(s)</span>
            </c:if>
        </div>

        <c:choose>
            <c:when test="${empty cartItems}">
                <div class="cart-empty">
                    <div class="ei">🍔</div>
                    <h2>Your cart is empty</h2>
                    <p>Looks like you haven't added anything yet. Let's fix that!</p>
                    <a href="${ctx}/home" class="browse-btn">🍽️ Browse Menu</a>
                </div>
            </c:when>

            <c:otherwise>
                <div class="cart-layout">
                    <div class="cart-list">
                        <c:forEach var="ci" items="${cartItems}">
                            <div class="cart-item">
                                <img class="ci-img" src="${ctx}/${ci.imagePath}" alt="${ci.itemName}" loading="lazy"
                                     onerror="if(!this.dataset.f){this.dataset.f=1;this.src='${ctx}/assets/uploads/sample.jpg';}">
                                <div class="ci-info">
                                    <div class="ci-name">${ci.itemName}</div>
                                    <div class="ci-unit">Rs. ${ci.unitPrice} each</div>
                                    <div style="margin-top:10px">
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.userId}">
                                                <div class="qty">
                                                    <button type="button" onclick="stepQty(this,-1,{cartId:${ci.id}})">−</button>
                                                    <input type="number" min="1" value="${ci.quantity}"
                                                           onchange="updateCartItem({cartId:${ci.id}}, this.value)">
                                                    <button type="button" onclick="stepQty(this,1,{cartId:${ci.id}})">+</button>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="qty">
                                                    <button type="button" onclick="stepQty(this,-1,{foodId:${ci.foodItemId}})">−</button>
                                                    <input type="number" min="1" value="${ci.quantity}"
                                                           onchange="updateCartItem({foodId:${ci.foodItemId}}, this.value)">
                                                    <button type="button" onclick="stepQty(this,1,{foodId:${ci.foodItemId}})">+</button>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="ci-right">
                                    <div class="ci-line">Rs. ${ci.lineTotal}</div>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.userId}">
                                            <button class="ci-remove" onclick="removeCartItem({cartId:${ci.id}})">🗑 Remove</button>
                                        </c:when>
                                        <c:otherwise>
                                            <button class="ci-remove" onclick="removeCartItem({foodId:${ci.foodItemId}})">🗑 Remove</button>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <div class="summary">
                        <h3>Order Summary</h3>
                        <div class="sum-row"><span>Subtotal</span><span>Rs. ${cartTotal}</span></div>
                        <div class="sum-row"><span>Delivery</span><span style="color:#22c55e;font-weight:700">FREE</span></div>
                        <div class="sum-row total"><span>Total</span><span class="v">Rs. ${cartTotal}</span></div>
                        <c:choose>
                            <c:when test="${not empty sessionScope.userId}">
                                <a href="${ctx}/checkout" class="checkout-btn">Proceed to Checkout →</a>
                            </c:when>
                            <c:otherwise>
                                <a href="${ctx}/login" class="checkout-btn">Sign in to Checkout →</a>
                            </c:otherwise>
                        </c:choose>
                        <a href="${ctx}/home" class="cont-link">← Continue shopping</a>
                        <div class="trust">🔒 Secure checkout · 🚚 Free delivery over Rs. 2000</div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>

    </div>
</div>

<script>
    function stepQty(btn, delta, opts){
        var input = btn.parentElement.querySelector('input');
        var v = parseInt(input.value || '1', 10) + delta;
        if (v < 1) v = 1;
        input.value = v;
        updateCartItem(opts, v);
    }
</script>

<jsp:include page="footer.jsp"/>