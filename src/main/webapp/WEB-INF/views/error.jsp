<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Oops - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<div class="container" style="text-align:center;max-width:500px">
    <div style="font-size:4rem;margin:40px 0 10px">😕</div>
    <h1>Something went wrong</h1>
    <p class="muted">We couldn't process that request. Please try again.</p>
    <a href="${ctx}/home" class="btn mt">Back to Home</a>
</div>
<jsp:include page="footer.jsp"/>
