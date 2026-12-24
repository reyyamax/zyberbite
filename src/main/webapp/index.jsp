<%@ page contentType="text/html;charset=UTF-8" %>
<%-- Entry point: forward straight to the Home servlet --%>
<% response.sendRedirect(request.getContextPath() + "/home"); %>
