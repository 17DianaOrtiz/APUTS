<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    Integer idUsuario = (Integer) session.getAttribute("id_usuario");
%>

<!-- 🔍 Unimos apuestas creadas y en las que el usuario participa -->
<sql:query dataSource="${sistema}" var="MisApuestas">
    SELECT DISTINCT a.id_apuesta, a.titulo, a.descripcion, a.aputs, a.fecha_apuesta, a.estado_ganada,
           CASE WHEN a.id_usuario = ? THEN 'Creador' ELSE 'Participante' END AS tipo
    FROM apuestas a
    LEFT JOIN apuestas_usuarios au ON a.id_apuesta = au.id_apuesta
    WHERE a.id_usuario = ? OR au.id_usuario = ?;
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="<%= idUsuario %>"/>
</sql:query>

<c:set var="apu" value="${MisApuestas.rows}" scope="request" />

