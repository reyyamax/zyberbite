<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Checkout - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/checkout.css">

<div class="copg">
    <div class="container">
        <div class="co-head"><h1>💳 Checkout</h1></div>
        <p class="co-sub">Almost there! Confirm your details to place your order.</p>
        <div class="co-steps">
            <div class="st done"><span class="n">✓</span> Cart</div><div class="bar"></div>
            <div class="st active"><span class="n">2</span> Checkout</div><div class="bar"></div>
            <div class="st"><span class="n">3</span> Done</div>
        </div>
        <c:if test="${not empty error}"><div class="alert">⚠️ ${error}</div></c:if>

        <form method="post" action="${ctx}/checkout" id="coForm">
            <div class="co-layout">
                <div>
                    <div class="co-card">
                        <div class="h"><span class="i">📍</span> Delivery Details</div>
                        <div class="b">
                            <div class="fg-row">
                                <div class="fg"><label>Full Name</label>
                                    <input type="text" name="customerName" value="${sessionScope.userName}" required></div>
                                <div class="fg"><label>Phone</label>
                                    <input type="text" name="phone" placeholder="07X XXX XXXX"></div>
                            </div>
                            <div class="fg"><label>Delivery Address</label>
                                <textarea name="address" rows="3" required placeholder="House no, street, city..."></textarea></div>
                            <div class="fg"><label>Order Note <span style="font-weight:400;color:#bdb3a9">(optional)</span></label>
                                <input type="text" name="note" placeholder="e.g. Ring the bell, no onions..."></div>
                        </div>
                    </div>
                    <div class="co-card">
                        <div class="h"><span class="i">💰</span> Payment Method</div>
                        <div class="b">
                            <label class="pay-opt sel" id="optCOD" onclick="selectPay('COD')">
                                <input type="radio" name="paymentMethod" value="COD" checked>
                                <div class="pi">💵</div>
                                <div class="pt"><b>Cash on Delivery</b><span>Pay with cash when your order arrives</span></div>
                                <div class="radio"></div>
                            </label>
                            <label class="pay-opt" id="optSTRIPE" onclick="selectPay('STRIPE')">
                                <input type="radio" name="paymentMethod" value="STRIPE">
                                <div class="pi">💳</div>
                                <div class="pt"><b>Card Payment (Stripe)</b><span>Test card: 4242 4242 4242 4242 · any date · any CVC</span></div>
                                <div class="radio"></div>
                            </label>
                        </div>
                    </div>
                </div>
                <div class="co-summary">
                    <h3>Order Summary</h3>
                    <c:forEach var="ci" items="${cartItems}">
                        <div class="co-line"><div class="nm">${ci.itemName} <small>× ${ci.quantity}</small></div>
                            <div class="vv">Rs. ${ci.lineTotal}</div></div>
                    </c:forEach>
                    <div class="co-div"></div>
                    <div class="co-line"><div class="nm">Subtotal</div><div class="vv">Rs. ${cartTotal}</div></div>
                    <div class="co-line"><div class="nm">Delivery</div><div class="vv" style="color:#22c55e">FREE</div></div>
                    <div class="co-div"></div>
                    <div class="co-tot"><span>Total</span><span class="v">Rs. ${cartTotal}</span></div>
                    <button type="submit" class="place-btn">🛍️ Place Order</button>
                    <div class="co-note">🔒 Secure checkout · You can pay with cash on delivery.</div>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    function selectPay(which){
        document.getElementById('optCOD').classList.toggle('sel', which === 'COD');
        document.getElementById('optSTRIPE').classList.toggle('sel', which === 'STRIPE');
        document.querySelector('input[value="'+which+'"]').checked = true;
        document.querySelector('.place-btn').textContent = which === 'STRIPE' ? '💳 Pay with Card' : '🛍️ Place Order';
    }
</script>

<jsp:include page="footer.jsp"/>