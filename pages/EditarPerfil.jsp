<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    // Verificar sesión
    if (session.getAttribute("id_usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }

    Integer idUsuario = (Integer) session.getAttribute("id_usuario");
%>


<sql:query var="u" dataSource="${sistema}">
    SELECT nombre, correo, contrasena
    FROM usuarios
    WHERE id_usuario = ?;
    <sql:param value="<%= idUsuario %>" />
</sql:query>

<c:set var="user" value="${u.rows[0]}" />

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Perfil</title>
    <link rel="stylesheet" href="../styles/editarPerfil.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-5">

    <div class="form-container">
        <h3 class="form-title">Editar Perfil</h3>

        <form action="../controller/ActualizarPerfil.jsp" method="post" class="row g-3">

            <input type="hidden" name="id_usuario" value="${sessionScope.id_usuario}">

            <div class="col-md-6">
                <label>Nombre</label>
                <input type="text" name="nombre" class="form-control" value="${user.nombre}" required>
            </div>

            <div class="col-md-6">
                <label>Correo</label>
                <input type="email" name="correo" class="form-control" value="${user.correo}" required>
            </div>

            <div class="col-md-6">
                <label>Contraseña</label>
                <input type="password" name="contrasena" class="form-control" value="${user.contrasena}" required>
            </div>

            <div class="col-md-12 buttons-row d-flex gap-3">
                <button class="btn btn-actualizar">Actualizar</button>
                <a href="PaginaPrincipal.jsp" class="btn btn-cancelar">Cancelar</a>
            </div>

        </form>
    </div>

</body>

</html>
