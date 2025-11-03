<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:query var="apuestasQuery" dataSource="${sistema}">
    SELECT * FROM apuestas ORDER BY fecha_apuesta DESC;
</sql:query>

<!-- Guardamos las filas en el request -->
<c:set var="apuestas" value="${apuestasQuery.rows}" scope="request" />
