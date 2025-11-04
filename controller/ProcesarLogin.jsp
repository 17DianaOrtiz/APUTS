<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:query var="resultado" dataSource="${sistema}">
    SELECT * FROM usuarios 
    WHERE correo = ? AND contrasena = ?;
    <sql:param value="${param.correo}" />
    <sql:param value="${param.contrasena}" />
</sql:query>

<c:choose>
    <c:when test="${resultado.rowCount > 0}">
        <!-- Guardar usuario en sesión -->
        <c:set var="usuario" value="${resultado.rows[0].nombre}" scope="session" />
        <c:set var="total_aputs" value="${resultado.rows[0].total_aputs}" scope="session" />
        <c:set var="id_usuario" value="${resultado.rows[0].id_usuario}" scope="session" />
        <c:set var="rol" value="${resultado.rows[0].rol}" scope="session" />
        <c:redirect url="../pages/PaginaPrincipal.jsp" />
    </c:when>
    <c:otherwise>
        <c:redirect url="../login.jsp?error=Correo o contraseña incorrectos" />
    </c:otherwise>
</c:choose>