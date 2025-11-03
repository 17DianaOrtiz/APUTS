<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ page import="java.sql.*" %>

<%
    String titulo = request.getParameter("titulo");
    String descripcion = request.getParameter("descripcion");
    String aputs = request.getParameter("aputs");
    String fechaVencimiento = request.getParameter("fecha_vencimiento");
    String idUsuario = (String) session.getAttribute("id_usuario"); // ID del usuario logueado
%>

<sql:setDataSource var="ds" driver="com.mysql.jdbc.Driver"
    url="jdbc:mysql://localhost/tu_base"
    user="root" password=""/>

<sql:update dataSource="${ds}" var="insertApuesta">
    INSERT INTO apuestas (titulo, descripcion, aputs, fecha_apuesta, fecha_vencimiento, id_usuario)
    VALUES (?, ?, ?, NOW(), ?, ?);
    <sql:param value="<%= titulo %>"/>
    <sql:param value="<%= descripcion %>"/>
    <sql:param value="<%= aputs %>"/>
    <sql:param value="<%= fechaVencimiento.replace('T', ' ') %>"/>
    <sql:param value="<%= idUsuario %>"/>
</sql:update>

<%-- ✅ Recuperar el ID de la última apuesta creada --%>
<sql:query dataSource="${ds}" var="ultimaApuesta">
    SELECT MAX(id_apuesta) AS id FROM apuestas WHERE id_usuario = ?;
    <sql:param value="<%= idUsuario %>"/>
</sql:query>

<%-- ✅ Insertar en apuestas_usuarios --%>
<sql:update dataSource="${ds}">
    INSERT INTO apuestas_usuarios (id_usuario, id_apuesta)
    VALUES (?, ?);
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="${ultimaApuesta.rows[0].id}"/>
</sql:update>

<jsp:forward page="../pages/Lugares.jsp" />