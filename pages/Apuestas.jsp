<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // Redirección si no hay usuario en sesión
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>


<jsp:include page="../controller/CargarApuestas.jsp" />

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apuestas - APUTS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../styles/PaginaPrincipal.css">
    <link rel="stylesheet" href="../styles/dark-mode.css">
</head>

<body>
    <script>
        (function() {
            var theme = localStorage.getItem('theme');
            if (theme === 'dark') {
                document.body.classList.add('dark-mode');
            }
        })();
    </script>

 
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold" href="PaginaPrincipal.jsp">APUTS UTS</a>
            <div class="d-flex align-items-center">
                <button id="theme-toggle" class="btn btn-light-mode">🌙</button>
                <span class="navbar-text me-3">👋 <c:out value="${sessionScope.usuario}" /></span>
                <form action="PaginaPrincipal.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light me-2 btn-sm" type="submit">Home</button>
                </form>
                <form action="Apuestas.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light me-2 btn-sm" type="submit">Apuestas</button>
                </form>
                <form action="Lugares.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light me-2 btn-sm" type="submit">Lugares</button>
                </form>
                <form action="../index.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light btn-sm" type="submit">Cerrar sesión</button>
                </form>
            </div>
        </div>
    </nav>

    <!-- SECCIÓN DE BIENVENIDA -->
    <div class="welcome-section">
        <h2>🎲 Gestión de Apuestas</h2>
        <p>Crea y consulta las apuestas disponibles entre los estudiantes.</p>
    </div>

    <div class="container mt-4">

        <!-- 🟢 BOTÓN NUEVA APUESTA -->
        <div class="d-flex justify-content-end mb-3">
            <form action="FormGuardarApuesta.jsp" method="get">
                <button type="submit" class="btn btn-success me-2">
                    <span class="fw-bold fs-5">+</span> Nueva Apuesta
                </button>
            </form>
            <form action="MisApuestas.jsp" method="get">
                <button type="submit" class="btn btn-success me-2">
                    <span class="fw-bold fs-5">❤</span> Mis Apuestas
                </button>
            </form>
        </div>

        <!-- 📋 TABLA DE APUESTAS -->
        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-primary">📄 Lista de Apuestas</h4>
                <div class="table-responsive mt-3">
                    <table class="table table-striped align-middle">
                        <thead class="table-primary">
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Descripción</th>
                                <th>Monto</th>
                                <th>Fecha</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty apuestas}">
                                    <c:forEach var="a" items="${apuestas}">
                                        <tr>
                                            <td>${a.id_apuesta}</td>
                                            <td>${a.titulo}</td>
                                            <td>${a.descripcion}</td>
                                            <td>${a.aputs}</td>
                                            <td>${a.fecha_apuesta}</td>
                                            <td>
                                                <div class="d-flex">
                                                    <%-- Obtener el estado de si el usuario ya apostó para esta apuesta --%>
                                                    <c:set var="usuarioYaAposto" value="${apuestasUsuarioStatus[a.id_apuesta]}" />

                                                    <!-- Si el usuario NO es el creador, mostrar Apostar -->
                                                    <c:if test="${a.id_usuario != sessionScope.id_usuario && a.estado_ganada == 0}">
                                                        <form method="post" action="../controller/Apostar.jsp">
                                                            <input type="hidden" name="id_apuesta" value="${a.id_apuesta}">
                                                            <button class="btn btn-sm btn-success me-2 text-white" ${usuarioYaAposto ? 'disabled' : ''}>
                                                                Apostar
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <c:if test="${a.id_usuario != sessionScope.id_usuario && a.estado_ganada == 0 && usuarioYaAposto}">
                                                        <span class="badge bg-secondary me-2">Ya apostaste</span>
                                                    </c:if>

                                                    <!-- Si el usuario SÍ es el creador, mostrar un mensaje o nada -->
                                                    <c:if test="${a.id_usuario == sessionScope.id_usuario}">
                                                        <span class="badge bg-info me-2">Tu apuesta</span>
                                                    </c:if>

                                                    <!-- Eliminar solo visible al creador y si no ha sido ganada -->
                                                    <c:if test="${a.id_usuario == sessionScope.id_usuario && a.estado_ganada == 0}">
                                                        <form method="post" action="../controller/EliminarApuesta.jsp">
                                                            <input type="hidden" name="id_apuesta" value="${a.id_apuesta}">
                                                            <button class="btn btn-sm btn-danger" type="submit"
                                                                    onclick="return confirm('¿Seguro que deseas eliminar esta apuesta?')">
                                                                Eliminar
                                                            </button>
                                                        </form>
                                                    </c:if>
                                                    <c:if test="${(sessionScope.rol == 'Administrador' || sessionScope.rol == 'Director') && a.estado_ganada == 0}">
                                                        <form method="post" action="../controller/MarcarGanada.jsp" class="me-2">
                                                            <input type="hidden" name="id_apuesta" value="${a.id_apuesta}">
                                                            <input type="hidden" name="aputs" value="${a.aputs}">
                                                            <button class="btn btn-warning btn-sm text-dark">
                                                                ✅ Ganó
                                                            </button>
                                                        </form>
                                                    </c:if>

                                                    <!-- Si ya se marcó como ganada -->
                                                    <c:if test="${a.estado_ganada == 1}">
                                                        <span class="badge bg-warning text-dark me-2">Pagada</span>
                                                    </c:if>

                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="6" class="text-center text-muted">No hay apuestas registradas.</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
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
    <script src="../js/theme.js" defer></script>
</body>
</html>
