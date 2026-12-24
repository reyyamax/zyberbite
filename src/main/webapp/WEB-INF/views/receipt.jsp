<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Receipt #${order.id} - ZyberBite</title>
    <style>
        *{box-sizing:border-box;margin:0;padding:0}
        body{font-family:'Segoe UI',Roboto,Arial,sans-serif;background:#f4ede6;color:#1d1712;padding:30px 16px}
        .wrap{max-width:430px;margin:0 auto}
        .actions{display:flex;gap:10px;margin-bottom:16px}
        .actions a,.actions button{flex:1;text-align:center;padding:12px;border-radius:11px;font-weight:700;font-size:.9rem;
            cursor:pointer;border:none;text-decoration:none;transition:.16s}
        .btn-print{background:linear-gradient(135deg,#ff6b35,#ff8a4c);color:#fff;box-shadow:0 8px 18px rgba(255,107,53,.3)}
        .btn-print:hover{transform:translateY(-2px)}
        .btn-back{background:#fff;border:1.5px solid #e6ddd3;color:#5b5249}

        /* the receipt paper */
        .receipt{background:#fff;border-radius:14px;padding:26px 24px;box-shadow:0 14px 36px rgba(0,0,0,.1);position:relative}
        .receipt::before,.receipt::after{content:"";position:absolute;left:0;right:0;height:14px;
            background:radial-gradient(circle at 8px -2px, transparent 7px, #fff 7px) repeat-x;background-size:16px 14px}
        .receipt::before{top:-7px}
        .receipt::after{bottom:-7px;transform:rotate(180deg)}

        .r-head{text-align:center;border-bottom:2px dashed #e6ddd3;padding-bottom:16px;margin-bottom:16px}
        .r-logo{font-size:1.5rem;font-weight:800;color:#ff6b35}
        .r-logo span{color:#1d1712}
        .r-sub{font-size:.78rem;color:#8a7f76;margin-top:3px}
        .r-meta{font-size:.8rem;color:#5b5249;margin-top:10px;line-height:1.7}
        .r-meta b{color:#1d1712}

        .paid-stamp{display:inline-block;margin-top:10px;border:2.5px solid #22c55e;color:#22c55e;font-weight:800;
            padding:4px 14px;border-radius:8px;font-size:.85rem;transform:rotate(-6deg);letter-spacing:1px;opacity:.9}
        .cod-stamp{border-color:#f59e0b;color:#f59e0b}

        table{width:100%;border-collapse:collapse;margin:6px 0}
        th{text-align:left;font-size:.72rem;text-transform:uppercase;letter-spacing:.5px;color:#8a7f76;
            border-bottom:1px solid #eee7df;padding:6px 0}
        th.r,td.r{text-align:right}
        td{padding:8px 0;font-size:.88rem;border-bottom:1px dashed #f0eee9;vertical-align:top}
        td .q{color:#ff6b35;font-weight:700;margin-right:5px}

        .totals{margin-top:12px;border-top:2px dashed #e6ddd3;padding-top:12px}
        .tr{display:flex;justify-content:space-between;font-size:.88rem;margin-bottom:7px;color:#5b5249}
        .tr.grand{font-size:1.25rem;font-weight:800;color:#1d1712;margin-top:8px}
        .tr.grand .v{color:#ff6b35}

        .r-foot{text-align:center;margin-top:18px;padding-top:14px;border-top:2px dashed #e6ddd3;font-size:.78rem;color:#8a7f76;line-height:1.7}
        .r-foot .ty{font-size:.95rem;font-weight:700;color:#1d1712;margin-bottom:4px}

        @media print{
            body{background:#fff;padding:0}
            .actions{display:none}
            .receipt{box-shadow:none;border-radius:0}
            .receipt::before,.receipt::after{display:none}
        }
    </style>
</head>
<body>
<div class="wrap">

    <div class="actions">
        <a href="${ctx}/orders" class="btn-back">← Back to Orders</a>
        <button class="btn-print" onclick="window.print()">🖨️ Print / Save PDF</button>
    </div>

    <div class="receipt">
        <div class="r-head">
            <div class="r-logo">Zyber<span>Bite</span> 🍔</div>
            <div class="r-sub">Online Food Ordering System · Matara, Sri Lanka</div>

            <div class="r-meta">
                <b>Receipt #${order.id}</b><br>
                Date: ${order.createdAt}<br>
                Customer: ${customer.fullName}<br>
                <c:if test="${not empty customer.phone}">Phone: ${customer.phone}<br></c:if>
                Deliver to: ${order.address}
            </div>

            <c:choose>
                <c:when test="${order.paymentMethod == 'COD'}">
                    <div class="paid-stamp cod-stamp">CASH ON DELIVERY</div>
                </c:when>
                <c:otherwise>
                    <div class="paid-stamp">PAID</div>
                </c:otherwise>
            </c:choose>
        </div>

        <table>
            <thead>
            <tr><th>Item</th><th class="r">Price</th><th class="r">Qty</th><th class="r">Total</th></tr>
            </thead>
            <tbody>
            <c:forEach var="it" items="${order.items}">
                <tr>
                    <td>${it.itemName}</td>
                    <td class="r">${it.unitPrice}</td>
                    <td class="r">${it.quantity}</td>
                    <td class="r">${it.lineTotal}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="totals">
            <div class="tr"><span>Subtotal</span><span>Rs. ${order.total}</span></div>
            <div class="tr"><span>Delivery</span><span>FREE</span></div>
            <div class="tr grand"><span>TOTAL</span><span class="v">Rs. ${order.total}</span></div>
        </div>

        <div class="r-meta" style="margin-top:14px;text-align:center">
            Payment: ${order.paymentMethod == 'COD' ? 'Cash on Delivery' : 'Card'}
            <c:if test="${not empty order.paymentRef}"><br>Ref: ${order.paymentRef}</c:if>
            <br>Status: ${order.status}
        </div>

        <div class="r-foot">
            <div class="ty">Thank you for your order! 🙏</div>
            We hope you enjoy your meal.<br>
            This is a computer-generated receipt.
        </div>
    </div>
</div>
</body>
</html>
