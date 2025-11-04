<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<c:set var="idApuesta" value="${param.id_apuesta}" />

<!-- 1. Cambiar estado a ganada -->
<sql:update dataSource="${sistema}">
    UPDATE apuestas
    SET estado_ganada = 1
    WHERE id_apuesta = ?;
    <sql:param value="${idApuesta}" />
</sql:update>

<!-- 2. Obtener el valor en APUTS de la apuesta -->
<sql:query var="infoApuesta" dataSource="${sistema}">
    SELECT aputs
    FROM apuestas
    WHERE id_apuesta = ?;
    <sql:param value="${idApuesta}" />
</sql:query>

<c:set var="valorApuesta" value="${infoApuesta.rows[0].aputs}" />

<!-- Obtener el id_usuario del creador de la apuesta -->
<sql:query var="creadorApuesta" dataSource="${sistema}">
    SELECT id_usuario
    FROM apuestas
    WHERE id_apuesta = ?;
    <sql:param value="${idApuesta}" />
</sql:query>

<c:set var="idCreador" value="${creadorApuesta.rows[0].id_usuario}" />

<!-- Sumar APUTS al creador de la apuesta -->
<sql:update dataSource="${sistema}">
    UPDATE usuarios
    SET total_aputs = total_aputs + ?
    WHERE id_usuario = ?;
    <sql:param value="${valorApuesta}" />
    <sql:param value="${idCreador}" />
</sql:update>

<!-- Registrar logro para el creador -->
<sql:update dataSource="${sistema}">
    INSERT INTO logros (id_usuario, id_apuesta, descripcion, fecha_obtencion)
    VALUES (?, ?, ?, NOW());
    <sql:param value="${idCreador}" />
    <sql:param value="${idApuesta}" />
    <sql:param value="El creador de la apuesta ganó ${valorApuesta} APUTS" />
</sql:update>

<!-- 3. Obtener todos los usuarios que participaron -->
<sql:query var="participantes" dataSource="${sistema}">
    SELECT id_usuario
    FROM apuestas_usuarios
    WHERE id_apuesta = ?;
    <sql:param value="${idApuesta}" />
</sql:query>

<!-- 4. Recorrer cada usuario y otorgar los APUTS -->
<c:forEach var="fila" items="${participantes.rows}">

    <!-- Sumar APUTS al usuario -->
    <sql:update dataSource="${sistema}">
        UPDATE usuarios
        SET total_aputs = total_aputs + ?
        WHERE id_usuario = ?;
        <sql:param value="${valorApuesta}" />
        <sql:param value="${fila.id_usuario}" />
    </sql:update>

    <!-- Registrar logro -->
    <sql:update dataSource="${sistema}">
        INSERT INTO logros (id_usuario, id_apuesta, descripcion, fecha_obtencion)
        VALUES (?, ?, ?, NOW());
        <sql:param value="${fila.id_usuario}" />
        <sql:param value="${idApuesta}" />
        <sql:param value="Ganaste la apuesta y obtuviste ${valorApuesta} APUTS" />
    </sql:update>

</c:forEach>

<!-- Redirigir -->
<c:redirect url="../pages/PaginaPrincipal.jsp?msg=Apuesta marcada como ganada" />
