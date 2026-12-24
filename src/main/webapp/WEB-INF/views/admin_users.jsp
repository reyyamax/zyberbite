<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Manage Users - ZyberBite" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<div class="container">
    <div class="flex between center mt">
        <h2 class="section-title">Manage Users</h2>
        <a href="${ctx}/admin" class="btn btn-outline btn-sm">&larr; Dashboard</a>
    </div>

    <table class="table mt">
        <thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Verified</th><th></th></tr></thead>
        <tbody>
        <c:forEach var="u" items="${users}">
            <tr>
                <td>${u.id}</td><td>${u.fullName}</td><td>${u.email}</td>
                <td>${u.role}</td>
                <td>${u.enabled ? 'Yes' : 'No'}</td>
                <td>
                    <c:if test="${u.role != 'ADMIN'}">
                        <form method="post" action="${ctx}/admin/delete-user" style="display:inline"
                              onsubmit="return confirm('Delete this user?')">
                            <input type="hidden" name="id" value="${u.id}">
                            <button class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<jsp:include page="footer.jsp"/>
