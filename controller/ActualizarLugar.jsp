<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:update dataSource="${sistema}">
    UPDATE lugares
    SET nombre = ?, descripcion = ?, categoria = ?, ubicacion = ?, aputs_valor = ?, fecha = ?
    WHERE id_lugar = ?;
    <sql:param value="${param.nombre}" />
    <sql:param value="${param.descripcion}" />
    <sql:param value="${param.categoria}" />
    <sql:param value="${param.ubicacion}" />
    <sql:param value="${param.aputs_valor}" />
    <sql:param value="${param.fecha}" />
    <sql:param value="${param.id_lugar}" />
</sql:update>

<%
    response.sendRedirect("../pages/Lugares.jsp");
%>