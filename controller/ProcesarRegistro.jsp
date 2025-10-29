<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<c:if test="${not empty param.correo}">
    <!-- Verificar si el correo ya existe -->
    <sql:query var="existe" dataSource="${sistema}">
        SELECT * FROM usuarios WHERE correo = ?;
        <sql:param value="${param.correo}" />
    </sql:query>

    <c:choose>
        <c:when test="${existe.rowCount > 0}">
            <div class="alert alert-danger text-center mt-4">
                ⚠️ El correo ya está registrado.
            </div>
            <meta http-equiv="refresh" content="2;url=Registro.jsp">
        </c:when>

        <c:otherwise>
            <!-- Insertar nuevo usuario -->
            <sql:update var="insertado" dataSource="${sistema}">
                INSERT INTO usuarios (nombre, correo, contrasena, programa, total_aputs)
                VALUES (?, ?, ?, ?, 10);
                <sql:param value="${param.nombre}" />
                <sql:param value="${param.correo}" />
                <sql:param value="${param.contrasena}" />
                <sql:param value="${param.programa}" />
            </sql:update>

            <div class="alert alert-success text-center mt-4">
                ✅ Registro exitoso. Redirigiendo al inicio...
            </div>
            <meta http-equiv="refresh" content="2;url=../index.jsp">
        </c:otherwise>
    </c:choose>
</c:if>