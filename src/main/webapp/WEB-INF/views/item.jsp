<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${item.name} - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="container">
    <p class="mt"><a href="${ctx}/home" style="color:var(--orange)">&larr; Back to menu</a></p>
    <div class="detail">
        <div>
            <img src="${ctx}/${item.imagePath}" alt="${item.name}"
                 onerror="this.src='${ctx}/assets/uploads/sample.png'">
        </div>
        <div>
            <c:if test="${not empty item.categoryName}">
                <span style="display:inline-block;background:#fff1e8;color:#e85a28;font-size:.78rem;font-weight:700;
                             padding:4px 12px;border-radius:99px;margin-bottom:8px">${item.categoryName}</span>
            </c:if>
            <h1>${item.name}</h1>
            <div class="price" style="font-size:1.6rem;margin:12px 0">Rs. ${item.price}</div>
            <p style="color:var(--gray);margin-bottom:20px">${item.description}</p>

            <div class="form-group" style="max-width:140px">
                <label>Quantity</label>
                <input type="number" id="qty" class="qty-input" value="1" min="1" style="width:100%">
            </div>

            <c:choose>
                <c:when test="${item.available}">
                    <button class="btn" onclick="addToCart(${item.id}, document.getElementById('qty').value)">Add to Cart</button>
                    <a href="${ctx}/cart" class="btn btn-outline">Go to Cart</a>
                </c:when>
                <c:otherwise>
                    <p class="alert alert-error">Currently unavailable</p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp"/>
