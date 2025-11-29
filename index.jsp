<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sistema APUTS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="styles/login.css">
    <link rel="stylesheet" href="styles/PaginaPrincipal.css">
    <link rel="stylesheet" href="styles/dark-mode.css">
</head>

<body class="login-page">
    <script>
        (function() {
            var theme = localStorage.getItem('theme');
            if (theme === 'dark') {
                document.body.classList.add('dark-mode');
            }
        })();
    </script>
    <div class="login-box">
        <h1>APUTS UTS</h1>
        <p>Inicia sesión para continuar</p>

        <form action="controller/ProcesarLogin.jsp" method="post">
            <input type="email" name="correo" placeholder="Correo institucional" required>
            <input type="password" name="contrasena" placeholder="Contraseña" required>
            <button type="submit">Ingresar</button>
        </form>

        <form action="pages/registro.jsp" method="get">
            <button type="submit" class="btn btn-info mt-2">Registrarse</button>
        </form>

        <c:if test="${not empty param.error}">
            <p class="error">${param.error}</p>
        </c:if>
    </div>
    <script src="js/theme.js" defer></script>
</body>
</html>
