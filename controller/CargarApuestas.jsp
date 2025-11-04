<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:query var="apuestasQuery" dataSource="${sistema}">
    SELECT * FROM apuestas ORDER BY fecha_apuesta DESC;
</sql:query>

<!-- Guardamos las filas en el request -->
<c:set var="apuestas" value="${apuestasQuery.rows}" scope="request" />

<%-- Crear un mapa para almacenar si el usuario ya apostó en cada apuesta --%>
<%
    java.util.HashMap<Integer, Boolean> apuestasUsuarioStatus = new java.util.HashMap<>();
    request.setAttribute("apuestasUsuarioStatus", apuestasUsuarioStatus);
%>


<c:forEach var="apuesta" items="${apuestas}">
    <sql:query var="apuestaUsuarioCheck" dataSource="${sistema}">
        SELECT COUNT(*) AS count FROM apuestas_usuarios
        WHERE id_apuesta = ? AND id_usuario = ?;
        <sql:param value="${apuesta.id_apuesta}" />
        <sql:param value="${sessionScope.id_usuario}" />
    </sql:query>
    <c:set target="${apuestasUsuarioStatus}" property="${apuesta.id_apuesta}" value="${apuestaUsuarioCheck.rows[0].count > 0}" />
</c:forEach>
