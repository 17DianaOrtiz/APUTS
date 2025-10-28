<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    // Protección: si no hay usuario en sesión, redirigir al login
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel Principal - APUTS</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
         @import url('../styles/PaginaPrincipal.css');  
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold" href="#">APUTS UTS</a>
            <div class="d-flex align-items-center">
                <span class="navbar-text me-3">👋 <%= session.getAttribute("usuario") %></span>
                <form action="../index.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light btn-sm" type="submit">Cerrar sesión</button>
                </form>
            </div>
        </div>
    </nav>

    <!-- SECCIÓN DE BIENVENIDA -->
    <div class="welcome-section">
        <h2>Bienvenido al sistema de gestión de APUTS 🎓</h2>
        <p>Consulta tu progreso, inscríbete en actividades y gana logros.</p>
    </div>

    <div class="container mt-5">

        <!-- 1️⃣ PROGRESO GENERAL -->
        <sql:query var="progreso" dataSource="${sistema}">
            SELECT * FROM vista_progreso WHERE nombre = ?;
            <sql:param value="${sessionScope.usuario}" />
        </sql:query>

        <c:forEach var="p" items="${progreso.rows}">
            <div class="card mb-4">
                <div class="card-body text-center">
                    <h4 class="card-title mb-3">Tu progreso de APUTS</h4>
                    <p><strong>Total APUTS:</strong> 
                        <c:out value="${p.total_aputs}" default="0" /> /96
                    </p>
                    <div class="progress mb-2">
                        <div class="progress-bar bg-success" role="progressbar"
                            style="width: <c:out value='${p.progreso_porcentaje}' default='0' />%;"
                            aria-valuenow="<c:out value='${p.progreso_porcentaje}' default='0' />"
                            aria-valuemin="0" aria-valuemax="100">
                            <c:out value="${p.progreso_porcentaje}" default="0" />%
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>

        <!-- 2️⃣ LUGARES DISPONIBLES -->
        <sql:query var="lugares" dataSource="${sistema}">
            SELECT * FROM lugares ORDER BY fecha DESC;
        </sql:query>

        <div class="card mb-4">
            <div class="card-body">
                <h4 class="card-title text-primary">🏫 Lugares y Actividades Disponibles</h4>
                <div class="table-responsive mt-3">
                    <table class="table table-striped align-middle">
                        <thead class="table-primary">
                            <tr>
                                <th>Nombre</th>
                                <th>Categoría</th>
                                <th>Descripción</th>
                                <th>APUTS</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="l" items="${lugares.rows}">
                                <tr>
                                    <td>${l.nombre}</td>
                                    <td>${l.categoria}</td>
                                    <td>${l.descripcion}</td>
                                    <td>${l.aputs_valor}</td>
                                    <td>
                                        <form method="post" action="inscribirse.jsp">
                                            <input type="hidden" name="id_lugar" value="${l.id_lugar}">
                                            <button class="btn btn-sm btn-success">Inscribirme</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- 3️⃣ LOGROS -->
        <sql:query var="logros" dataSource="${sistema}">
            SELECT * FROM logros 
            INNER JOIN usuarios ON logros.id_usuario = usuarios.id_usuario 
            WHERE usuarios.nombre = ?;
            <sql:param value="${sessionScope.usuario}" />
        </sql:query>

        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-warning">🏅 Tus Logros</h4>
                <c:choose>
                    <c:when test="${logros.rowCount > 0}">
                        <ul class="list-group mt-3">
                            <c:forEach var="l" items="${logros.rows}">
                                <li class="list-group-item">
                                    <strong>${l.nombre}</strong> — ${l.descripcion}
                                    <span class="text-muted float-end">${l.fecha_obtencion}</span>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted mt-3">Aún no has obtenido logros. ¡Sigue participando! 🌟</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </div>

    <footer>
        <p>© 2025 APUTS UTS — Sistema de seguimiento académico</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>