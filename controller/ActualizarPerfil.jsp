<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<jsp:useBean id="now" class="java.util.Date" />

<c:set var="id" value="${param.id_usuario}" />
<c:set var="nombre" value="${param.nombre}" />
<c:set var="correo" value="${param.correo}" />
<c:set var="clave" value="${param.contrasena}" />

<sql:update dataSource="${sistema}">
    UPDATE usuarios
    SET nombre = ?, correo = ?, contrasena = ?
    WHERE id_usuario = ?;
    <sql:param value="${nombre}" />
    <sql:param value="${correo}" />
    <sql:param value="${clave}" />
    <sql:param value="${id}" />
</sql:update>

<!-- Actualizar sesión correctamente -->
<c:set scope="session" var="nombre" value="${nombre}" />
<c:set scope="session" var="correo" value="${correo}" />

<!-- Redirigir -->
<c:redirect url="../paginas/PaginaPrincipal.jsp" />
