<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<!-- 1. Consultar todos los lugares -->
<sql:query var="lugares" dataSource="${sistema}">
    SELECT * FROM lugares ORDER BY fecha DESC;
</sql:query>

<!-- 2. Pasar datos a request -->
<c:set var="lugaresData" value="${lugares.rows}" scope="request" />

<%
    // 3. Crear HashMap compatible con Tomcat 8
    java.util.HashMap<Integer, Boolean> mapaInscritos = new java.util.HashMap<>();
    request.setAttribute("lugaresUsuarioInscritoStatus", mapaInscritos);

    Integer idUsuario = (Integer) session.getAttribute("id_usuario");

    if (idUsuario != null) {
%>

<!-- 4. Revisar inscripción por cada lugar -->
<c:forEach var="lugar" items="${lugaresData}">

    <sql:query var="inscritoCheck" dataSource="${sistema}">
        SELECT COUNT(*) AS total
        FROM inscripciones
        WHERE id_lugar = ?
          AND id_usuario = ?;
        <sql:param value="${lugar.id_lugar}" />
        <sql:param value="<%= idUsuario %>" />
    </sql:query>

    <c:set var="estaInscrito" value="${inscritoCheck.rows[0].total > 0}" />
    <c:set var="lugarTemp" value="${lugar.id_lugar}" />

<%
        // Recuperar valores EL
        Integer idLugar = (Integer) pageContext.getAttribute("lugarTemp");
        Boolean usuarioInscrito = (Boolean) pageContext.getAttribute("estaInscrito");

        // Guardarlo en el HashMap
        mapaInscritos.put(idLugar, usuarioInscrito);
%>

</c:forEach>

<%
    }
%>

