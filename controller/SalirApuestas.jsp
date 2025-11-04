<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    // Recuperar los parámetros del formulario
    int idUsuario = Integer.parseInt(request.getParameter("id_usuario"));
    int idApuesta = Integer.parseInt(request.getParameter("id_apuesta"));
%>

<sql:update dataSource="${sistema}">
    DELETE FROM apuestas_usuarios
    WHERE id_usuario = ? AND id_apuesta = ?;
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="<%= idApuesta %>"/>
</sql:update>

<%
    response.sendRedirect("../pages/MisApuestas.jsp");
%>