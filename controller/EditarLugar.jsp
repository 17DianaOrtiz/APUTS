
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>


<c:if test="${not empty param.id_lugar}">
    <sql:query dataSource="${sistema}" var="lugarData">
        SELECT * FROM lugares WHERE id_lugar = ?;
        <sql:param value="${param.id_lugar}" />
    </sql:query>
    <c:set var="lugar" value="${lugarData.rows[0]}" scope="request" />
</c:if>