<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:update dataSource="${sistema}">
    INSERT INTO lugares (nombre, descripcion, categoria, ubicacion, aputs_valor, fecha)
    VALUES (?, ?, ?, ?, ?, ?);
    <sql:param value="${param.nombre}" />
    <sql:param value="${param.descripcion}" />
    <sql:param value="${param.categoria}" />
    <sql:param value="${param.ubicacion}" />
    <sql:param value="${param.aputs_valor}" />
    <sql:param value="${param.fecha}" />
</sql:update>

<%
    response.sendRedirect("../pages/Lugares.jsp");
%>
