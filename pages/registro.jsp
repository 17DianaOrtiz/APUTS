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

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../styles/PaginaPrincipal.css">
    <link rel="stylesheet" href="../styles/registro.css">
    <link rel="stylesheet" href="../styles/dark-mode.css">
</head>

<body class="register-page">
    <script>
        (function() {
            var theme = localStorage.getItem('theme');
            if (theme === 'dark') {
                document.body.classList.add('dark-mode');
            }
        })();
    </script>

<div class="register-box">
    <h1>Registro APUTS</h1>
    <p class="subtitle">Crea tu cuenta para empezar a acumular APUTS</p>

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

<script src="httpshttps://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="../js/theme.js" defer></script>
</body>
</html>