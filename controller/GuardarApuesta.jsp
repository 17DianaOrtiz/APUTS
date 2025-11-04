<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ page import="java.sql.*" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    String titulo = request.getParameter("titulo");
    String descripcion = request.getParameter("descripcion");
    String aputs = request.getParameter("aputs");
    String fechaVencimiento = request.getParameter("fecha_vencimiento");
    Integer idUsuario = (Integer) session.getAttribute("id_usuario"); // ID del usuario logueado
%>

<sql:update dataSource="${sistema}" var="insertApuesta">
    INSERT INTO apuestas (titulo, descripcion, aputs, fecha_apuesta, fecha_vencimiento, id_usuario)
    VALUES (?, ?, 1, NOW(), ?, ?);
    <sql:param value="<%= titulo %>"/>
    <sql:param value="<%= descripcion %>"/>
    <sql:param value="<%= fechaVencimiento.replace('T', ' ') %>"/>
    <sql:param value="<%= idUsuario %>"/>
</sql:update>

<%
    response.sendRedirect("../pages/Apuestas.jsp");
%>