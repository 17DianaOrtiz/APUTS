<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<sql:query var="lugares" dataSource="${sistema}">
    SELECT * FROM lugares ORDER BY fecha DESC;
</sql:query>
<c:set var="lugaresData" value="${lugares.rows}" scope="request" />