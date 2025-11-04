<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    Integer idUsuario = (Integer) session.getAttribute("id_usuario");
    String idLugar = request.getParameter("id_lugar");
%>

<!-- 1️⃣ Obtener los Aputs del lugar -->
<sql:query dataSource="${sistema}" var="datosLugar">
    SELECT aputs_valor FROM lugares WHERE id_lugar = ?;
    <sql:param value="<%= idLugar %>" />
</sql:query>

<c:set var="valorAputs" value="0" />
<c:forEach var="l" items="${datosLugar.rows}">
    <c:set var="valorAputs" value="${l.aputs_valor}" />
</c:forEach>

<!-- 2️⃣ Insertar la inscripción -->
<sql:update dataSource="${sistema}" var="insertarInscripcion">
    INSERT INTO inscripciones (id_usuario, id_lugar, fecha_inscripcion)
    VALUES (?, ?, NOW());
    <sql:param value="<%= idUsuario %>" />
    <sql:param value="<%= idLugar %>" />
</sql:update>

<!-- 3️⃣ Sumar los Aputs al usuario -->
<sql:update dataSource="${sistema}" var="actualizarUsuario">
    UPDATE usuarios SET total_aputs = total_aputs + ? WHERE id_usuario = ?;
    <sql:param value="${valorAputs}" />
    <sql:param value="<%= idUsuario %>" />
</sql:update>

<!-- 4️⃣ Confirmar -->
<script>
    alert("✅ Te has inscrito correctamente y ganaste ${valorAputs} Aputs.");
    window.location.href = "../pages/Lugares.jsp";
</script>
