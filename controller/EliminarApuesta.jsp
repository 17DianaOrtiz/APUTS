<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    int idApuesta = Integer.parseInt(request.getParameter("id_apuesta"));
%>

<!-- Primero eliminamos los registros relacionados -->
<sql:update dataSource="${sistema}">
    DELETE FROM apuestas_usuarios
    WHERE id_apuesta = ?;
    <sql:param value="<%= idApuesta %>"/>
</sql:update>

<!-- Luego eliminamos la apuesta -->
<sql:update dataSource="${sistema}">
    DELETE FROM apuestas
    WHERE id_apuesta = ?;
    <sql:param value="<%= idApuesta %>"/>
</sql:update>

<%
    response.sendRedirect("../pages/Apuestas.jsp");
%>