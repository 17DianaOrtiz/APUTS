<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sistema APUTS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        @import url('styles/login.css');
    </style>
</head>

<body>
<div class="login-box">
    <h1>APUTS UTS</h1>
    <p>Inicia sesión para continuar</p>

    <!-- 🔹 Formulario: envía datos al controlador -->
    <form action="controller/ProcesarLogin.jsp" method="post">
        <input type="email" name="correo" placeholder="Correo institucional" required>
        <input type="password" name="contrasena" placeholder="Contraseña" required>
        <button type="submit">Ingresar</button>
    </form>

    <form action="pages/registro.jsp" method="get">
        <button type="submit" class="btn btn-info mt-2">Registrarse</button>
    </form>

    <!-- Mensaje de error (si existe) -->
    <c:if test="${not empty param.error}">
        <p class="error">${param.error}</p>
    </c:if>
</div>
</body>
</html>