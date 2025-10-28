<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - APUTS UTS</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Estilos personalizados -->
    <style>
       @import url('../styles/registro.css');  
    </style>
</head>

<body>

<div class="register-box">
    <h1>Registro APUTS</h1>
    <p class="subtitle">Crea tu cuenta para empezar a acumular APUTS</p>

    <!-- Formulario -->
    <form method="post">
        <div class="mb-3">
            <input type="text" name="nombre" class="form-control" placeholder="Nombre completo" required>
        </div>

        <div class="mb-3">
            <input type="email" name="correo" class="form-control" placeholder="Correo institucional" required>
        </div>

        <div class="mb-3">
            <input type="password" name="contrasena" class="form-control" placeholder="Contraseña" required>
        </div>

        <div class="mb-3">
            <input type="text" name="programa" class="form-control" placeholder="Programa académico">
        </div>

        <button type="submit" class="btn btn-primary">Registrarme</button>
    </form>

    <!-- Mensaje de conexión -->
    <sql:query var="test" dataSource="${sistema}">
        SELECT NOW() AS fecha;
    </sql:query>
    <p class="text-center text-muted mt-3" style="font-size: 13px;">
        Conectado - Fecha del servidor: <strong><c:out value="${test.rows[0].fecha}" /></strong>
    </p>

    <!-- Lógica JSP -->
    <c:if test="${not empty param.correo}">
        <sql:query var="existe" dataSource="${sistema}">
            SELECT * FROM usuarios WHERE correo = ?;
            <sql:param value="${param.correo}" />
        </sql:query>

        <c:choose>
            <c:when test="${existe.rowCount > 0}">
                <div class="alert alert-danger mt-4 text-center">
                    ⚠️ El correo ya está registrado.
                </div>
            </c:when>

            <c:otherwise>
                <sql:update var="insertado" dataSource="${sistema}">
                    INSERT INTO usuarios (nombre, correo, contrasena, programa)
                    VALUES (?, ?, ?, ?);
                    <sql:param value="${param.nombre}" />
                    <sql:param value="${param.correo}" />
                    <sql:param value="${param.contrasena}" />
                    <sql:param value="${param.programa}" />
                </sql:update>

                <div class="alert alert-success mt-4 text-center">
                    ✅ Registro exitoso. Redirigiendo...
                </div>
                <meta http-equiv="refresh" content="2;url=../index.jsp">
            </c:otherwise>
        </c:choose>
    </c:if>

    <div class="login-link">
        ¿Ya tienes cuenta? <a href="../index.jsp">Inicia sesión aquí</a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>