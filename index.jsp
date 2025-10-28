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
    <style>
        @import url('styles/login.css');    
    </style>
    <title>Login - Sistema APUTS</title>
    
</head>
<body>

    <div class="login-box">
        <h1>APUTS UTS</h1>
        <p>Inicia sesión para continuar</p>

        <form method="post">
            <input type="email" name="correo" placeholder="Correo institucional" required>
            <input type="password" name="contrasena" placeholder="Contraseña" required>
            <button type="submit">Ingresar</button>
        </form>

        <!-- 🔹 Nuevo botón de registro -->
        <form action="pages/registro.jsp" method="get">
            <button type="submit" style="
                width:100%;
                background-color:#00c3ff;
                color:white;
                border:none;
                padding:12px;
                border-radius:10px;
                font-size:16px;
                margin-top:10px;
                cursor:pointer;
                transition:background 0.3s;">
                Registrarse
            </button>
        </form>

        <c:if test="${not empty param.correo}">
            <sql:query var="resultado" dataSource="${sistema}">
                SELECT * FROM usuarios 
                WHERE correo = ? AND contrasena = ?;
                <sql:param value="${param.correo}" />
                <sql:param value="${param.contrasena}" />
            </sql:query>

            <c:choose>
                <c:when test="${resultado.rowCount > 0}">
                    <c:set var="usuario" value="${resultado.rows[0].nombre}" scope="session" />
                    <c:redirect url="pages/PaginaPrincipal.jsp" />
                </c:when>
                <c:otherwise>
                    <p class="error">Correo o contraseña incorrectos.</p>
                </c:otherwise>
            </c:choose>
        </c:if>
    </div>

</body>
</html>
