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


<jsp:include page="../controller/MisApuestas.jsp" />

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

   
    <div class="welcome-section">
        <h2>🎲 Mis Apuestas</h2>
        <p>Consulta las apuestas que has realizado y en las que has apostado.</p>
    </div>

    <div class="container mt-4">

      
        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-success">📢 Apuestas que he creado</h4>
                <div class="table-responsive mt-3">
                    <table class="table table-striped align-middle">
                        <thead class="table-success">
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Descripción</th>
                                <th>APUTS</th>
                                <th>Fecha</th>
                            </tr>
                        </thead>
                        <tbody>
 
                            <c:choose>
                                <c:when test="${not empty Creadas}">
                                    <c:forEach var="a" items="${Creadas}">
                                        <tr>
                                            <td>${a.id_apuesta}</td>
                                            <td>${a.titulo}</td>
                                            <td>${a.descripcion}</td>
                                            <td>${a.aputs}</td>
                                            <td>${a.fecha_apuesta}</td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr><td colspan="5" class="text-center text-muted">No has creado apuestas aún.</td></tr>
                                </c:otherwise>
                            </c:choose>
                           
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        
        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-primary">🎲 Apuestas en las que participo</h4>
                <div class="table-responsive mt-3">
                    <table class="table table-striped align-middle">
                        <thead class="table-primary">
                            <tr>
                                <th>ID</th>
                                <th>Título</th>
                                <th>Descripción</th>
                                <th>APUTS</th>
                                <th>Fecha</th>
                                <th>Acción</th>
                            </tr>
                        </thead>
                        <tbody>
                            
                                    <c:choose>
                                        <c:when test="${not empty Registradas}">
                                            <c:forEach var="r" items="${Registradas}">
                                                <tr>
                                                    <td>${r.id_apuesta}</td>
                                                    <td>${r.titulo}</td>
                                                    <td>${r.descripcion}</td>
                                                    <td>${r.aputs}</td>
                                                    <td>${r.fecha_apuesta}</td>
                                                    <td>
                                                        <form method="post" action="../controller/SalirApuestas.jsp" onsubmit="return confirmarSalida()">
                                                            <input type="hidden" name="id_usuario" value="${sessionScope.id_usuario}">
                                                            <input type="hidden" name="id_apuesta" value="${r.id_apuesta}">
                                                            <button class="btn btn-sm btn-danger" type="submit">Salir</button>
                                                        </form>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr><td colspan="6" class="text-center text-muted">No estás inscrito en ninguna apuesta.</td></tr>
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
    <script>
    function confirmarSalida() {
        return confirm("¿Estás seguro de que deseas salir de esta apuesta?");
    }
    </script>
</body>
</html>
