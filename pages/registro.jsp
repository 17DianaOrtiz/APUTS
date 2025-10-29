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
    <form action="../controller/ProcesarRegistro.jsp" method="post">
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

        <button type="submit" class="btn btn-primary w-100">Registrarme</button>
    </form>

    <!-- Mensaje de conexión -->
    <sql:query var="test" dataSource="${sistema}">
        SELECT NOW() AS fecha;
    </sql:query>
    <p class="text-center text-muted mt-3" style="font-size: 13px;">
        Conectado - Fecha del servidor: <strong><c:out value="${test.rows[0].fecha}" /></strong>
    </p>

    <div class="login-link mt-3 text-center">
        ¿Ya tienes cuenta? <a href="../index.jsp">Inicia sesión aquí</a>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>