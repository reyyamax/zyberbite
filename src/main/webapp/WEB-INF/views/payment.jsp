<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Payment - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/payment.css">

<div class="paypg">
    <div class="container">
        <div class="pay-wrap">

            <div class="pay-title">
                <h1>🔒 Secure Card Payment</h1>
                <p>Demo payment — no real money is charged</p>
                <div class="pay-amount">Pay Rs. ${order.total}</div>
            </div>

            <!-- live credit card preview -->
            <div class="cc" id="ccCard">
                <div class="cc-top">
                    <div class="brand">ZyberPay</div>
                    <div class="chip"></div>
                </div>
                <div class="cc-no" id="ccNo">•••• •••• •••• ••••</div>
                <div class="cc-bot">
                    <div><span class="lbl">Card Holder</span><span class="val" id="ccName">YOUR NAME</span></div>
                    <div><span class="lbl">Expires</span><span class="val" id="ccExp">MM/YY</span></div>
                </div>
                <div class="cardtype"><div class="c1"></div><div class="c2"></div></div>
            </div>

            <!-- payment form -->
            <form class="pay-form" method="post" action="${ctx}/payment" id="payForm">
                <input type="hidden" name="orderId" value="${order.id}">

                <div class="demo-hint">💳 Demo: use card <b>4242 4242 4242 4242</b> · any future date · any CVC</div>

                <div class="pf">
                    <label>Card Number</label>
                    <input type="text" id="cardNumber" name="cardNumber" inputmode="numeric"
                           maxlength="19" placeholder="4242 4242 4242 4242" required
                           oninput="onCardNo(this)">
                </div>
                <div class="pf">
                    <label>Card Holder Name</label>
                    <input type="text" id="cardName" name="cardName" placeholder="John Doe" required
                           oninput="document.getElementById('ccName').textContent=(this.value||'YOUR NAME').toUpperCase()">
                </div>
                <div class="pf-row">
                    <div class="pf">
                        <label>Expiry (MM/YY)</label>
                        <input type="text" id="cardExp" name="cardExp" maxlength="5" placeholder="12/27" required
                               oninput="onExp(this)">
                    </div>
                    <div class="pf">
                        <label>CVC</label>
                        <input type="text" id="cardCvc" name="cardCvc" inputmode="numeric" maxlength="4"
                               placeholder="123" required>
                    </div>
                </div>

                <button type="submit" class="pay-btn" id="payBtn">Pay Rs. ${order.total} →</button>
                <div class="secure">🔒 Secured by ZyberPay (demo)</div>
            </form>

            <a href="${ctx}/checkout" class="pay-cancel">← Cancel and go back</a>
        </div>
    </div>
</div>

<!-- processing overlay -->
<div id="payOverlay">
    <div class="spin"></div>
    <div class="ptxt">Processing your payment...</div>
</div>

<script>
    // format card number as #### #### #### ####
    function onCardNo(el){
        var v = el.value.replace(/\D/g,'').slice(0,16);
        el.value = v.replace(/(.{4})/g,'$1 ').trim();
        document.getElementById('ccNo').textContent =
            (el.value + ' •••• •••• •••• ••••').slice(0, 19) || '•••• •••• •••• ••••';
    }
    // format expiry MM/YY
    function onExp(el){
        var v = el.value.replace(/\D/g,'').slice(0,4);
        if (v.length >= 3) v = v.slice(0,2) + '/' + v.slice(2);
        el.value = v;
        document.getElementById('ccExp').textContent = v || 'MM/YY';
    }
    // show processing overlay on submit (fake delay handled by server redirect)
    document.getElementById('payForm').addEventListener('submit', function(){
        document.getElementById('payBtn').disabled = true;
        var ov = document.getElementById('payOverlay');
        ov.style.display = 'flex';
    });
</script>

<jsp:include page="footer.jsp"/>
