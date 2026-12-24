<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : 'ZyberBite'}</title>
    <!-- Bootstrap 5 (CDN) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Your site styles -->
    <link rel="stylesheet" href="${ctx}/assets/css/style.css">
    <c:if test="${not empty pageCss}">
        <link rel="stylesheet" href="${ctx}${pageCss}">
    </c:if>
</head>
<body data-ctx="${ctx}">

<!-- ===== Bootstrap responsive navbar ===== -->
<nav class="navbar navbar-expand-lg navbar-light bg-white sticky-top zb-nav">
    <div class="container">
        <a class="navbar-brand zb-logo" href="${ctx}/home">Zyber<span>Bite</span> 🍔</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#zbNav"
                aria-controls="zbNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="zbNav">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
                <li class="nav-item"><a class="nav-link" href="${ctx}/home">Home</a></li>
                <li class="nav-item">
                    <a class="nav-link" href="${ctx}/cart">Cart
                        <span id="cartCount" class="badge rounded-pill zb-cartbadge">0</span></a>
                </li>
                <c:choose>
                    <c:when test="${not empty sessionScope.userId}">
                        <c:if test="${sessionScope.userRole == 'ADMIN'}">
                            <li class="nav-item"><a class="nav-link" href="${ctx}/admin">Admin</a></li>
                        </c:if>
                        <li class="nav-item"><a class="nav-link" href="${ctx}/orders">My Orders</a></li>
                        <li class="nav-item"><span class="nav-link fw-semibold text-dark">Hi, ${sessionScope.userName}</span></li>
                        <li class="nav-item"><a class="btn zb-btn btn-sm ms-lg-2" href="${ctx}/logout">Logout</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item"><a class="nav-link" href="${ctx}/login">Sign In</a></li>
                        <li class="nav-item"><a class="btn zb-btn btn-sm ms-lg-2" href="${ctx}/signup">Sign Up</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>
