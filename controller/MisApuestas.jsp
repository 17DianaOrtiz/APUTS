<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    Integer idUsuario = (Integer) session.getAttribute("id_usuario");
%>

<!-- 🔹 Apuestas creadas por el usuario -->
<sql:query var="apuestasCreadas" dataSource="${sistema}">
    SELECT a.id_apuesta, a.titulo, a.descripcion, a.aputs, a.fecha_apuesta
    FROM apuestas a
    WHERE a.id_usuario = ?
    ORDER BY a.fecha_apuesta DESC;
    <sql:param value="<%= idUsuario %>" />
</sql:query>
<c:set var="Creadas" value="${apuestasCreadas.rows}" scope="request" />

<!-- 🔹 Apuestas en las que el usuario se ha inscrito -->
<sql:query var="apuestasRegistradas" dataSource="${sistema}">
    SELECT a.id_apuesta, a.titulo, a.descripcion, a.aputs, a.fecha_apuesta, au.id_registro
    FROM apuestas_usuarios au
    INNER JOIN apuestas a ON a.id_apuesta = au.id_apuesta
    WHERE au.id_usuario = ?
    ORDER BY a.fecha_apuesta DESC;
    <sql:param value="<%= idUsuario %>" />
</sql:query>
<c:set var="Registradas" value="${apuestasRegistradas.rows}" scope="request" />