<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<!-- Consulta de logros -->
<sql:query var="logros" dataSource="${sistema}">
    SELECT * FROM logros 
    INNER JOIN usuarios ON logros.id_usuario = usuarios.id_usuario 
    WHERE usuarios.nombre = ?;
    <sql:param value="${sessionScope.usuario}" />
</sql:query>

<!-- Consulta combinada de total_aputs y promedios -->
<sql:query var="aputsStats" dataSource="${sistema}">
    SELECT
        u.total_aputs,
        (96 - u.total_aputs) AS aputs_faltantes,
        COALESCE(AVG(CASE 
            WHEN a.fecha_Obtencion >= DATE_SUB(CURDATE(), INTERVAL 7 DAY) 
            THEN a.cantidad END), 0) AS promedio_semanal,
        COALESCE(AVG(CASE 
            WHEN a.fecha_Obtencion >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
            THEN a.cantidad END), 0) AS promedio_mensual,
        COALESCE(AVG(CASE 
            WHEN YEAR(a.fecha_Obtencion) = YEAR(NOW())
            THEN a.cantidad END), 0) AS promedio_anual,
        COALESCE(AVG(CASE 
            WHEN YEAR(a.fecha_Obtencion) = YEAR(NOW()) AND 
                 ((MONTH(NOW()) BETWEEN 1 AND 6 AND MONTH(a.fecha_Obtencion) BETWEEN 1 AND 6)
              OR (MONTH(NOW()) BETWEEN 7 AND 12 AND MONTH(a.fecha_Obtencion) BETWEEN 7 AND 12))
            THEN a.cantidad END), 0) AS promedio_semestral
    FROM usuarios u
    LEFT JOIN aputs a ON u.id_usuario = a.id_usuario
    WHERE u.id_usuario = ?
    GROUP BY u.id_usuario;
    <sql:param value="${sessionScope.id_usuario}" />
</sql:query>

<!-- Guardar resultados en sesión -->
<c:set var="total_aputs" value="${aputsStats.rows[0].total_aputs}" scope="session" />
<c:set var="aputsFaltantesSess" value="${aputsStats.rows[0].aputs_faltantes}" scope="session"/>
<c:set var="promedioSemanalSess" value="${aputsStats.rows[0].promedio_semanal}" scope="session"/>
<c:set var="promedioMensualSess" value="${aputsStats.rows[0].promedio_mensual}" scope="session"/>
<c:set var="promedioAnualSess" value="${aputsStats.rows[0].promedio_anual}" scope="session"/>
<c:set var="promedioSemestralSess" value="${aputsStats.rows[0].promedio_semestral}" scope="session"/>

<!-- Calcular porcentaje -->
<c:set var="aputsPorcentaje" scope="session" value="${(total_aputs / 96) * 100}" />