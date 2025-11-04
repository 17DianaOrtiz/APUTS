<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    // Validar sesión
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }

    String idLugar = request.getParameter("id_lugar");

    if (idLugar != null && !idLugar.isEmpty()) {
%>

    <sql:update dataSource="${sistema}">
        DELETE FROM lugares WHERE id_lugar = ?;
        <sql:param value="<%= idLugar %>" />
    </sql:update>

<%
    }
    response.sendRedirect("../pages/Lugares.jsp");
%>
