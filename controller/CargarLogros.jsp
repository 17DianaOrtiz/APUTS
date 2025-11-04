<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:query var="logrosQuery" dataSource="${sistema}">
    SELECT a.titulo, l.descripcion, l.fecha_obtencion
    FROM logros l
    JOIN apuestas a ON l.id_apuesta = a.id_apuesta
    WHERE l.id_usuario = ? <sql:param value="${sessionScope.id_usuario}" />
    ORDER BY l.fecha_obtencion DESC;
</sql:query>

<!-- Guardamos las filas en el request -->
<c:set var="logros" value="${logrosQuery.rows}" scope="request" />