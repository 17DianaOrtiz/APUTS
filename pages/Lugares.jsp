
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    // Redirección si no hay usuario en sesión
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>


<sql:query var="lugares" dataSource="${sistema}">
    SELECT * FROM lugares ORDER BY fecha DESC;
</sql:query>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel Principal - APUTS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>@import url('../styles/PaginaPrincipal.css');</style>
</head>

<body>
    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold" href="#">APUTS UTS</a>
            <div class="d-flex align-items-center">
                <span class="navbar-text me-3">👋 <c:out value="${sessionScope.usuario}" /></span>
                <form action="Lugares.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light btn-sm" type="submit">Lugares</button>
                </form>
                <form action="../index.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light btn-sm" type="submit">Cerrar sesión</button>
                </form>
            </div>
        </div>
    </nav>

    <!-- SECCIÓN DE BIENVENIDA -->
    <div class="welcome-section">
        <h2>Sistema de gestión de APUTS 🎓</h2>
        <p>LUGARES DISPONIBLES</p>
    </div>

        <!-- 2️⃣ LUGARES DISPONIBLES -->
        <div class="card mb-4">
            <div class="card-body">
                <h4 class="card-title text-primary">🏫 Lugares y Actividades Disponibles</h4>
                <div class="table-responsive mt-3">
                    <table class="table table-striped align-middle">
                        <thead class="table-primary">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Categoría</th>
                                <th>Ubicacion</th>
                                <th>APUTS</th>
                                <th>Fecha</th>
                                <th>Accion</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="l" items="${lugares.rows}">
                                <tr>
                                    <td>${l.id_lugar}</td>
                                    <td>${l.nombre}</td>
                                    <td>${l.descripcion}</td>
                                    <td>${l.categoria}</td>
                                    <td>${l.ubicacion}</td>
                                    <td>${l.aputs_valor}</td>
                                    <td>${l.fecha}</td>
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

       

    </div>

    <footer>
        <p>© 2025 APUTS UTS — Sistema de seguimiento académico</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>