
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


<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel Principal - APUTS</title>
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
        <h2>Sistema de gestión de APUTS 🎓</h2>
        <p>LUGARES DISPONIBLES</p>
    </div>

    <div class="container mt-5">

        <c:if test="${sessionScope.rol eq 'Administrador' or sessionScope.rol eq 'Director'}">
            <div class="d-flex justify-content-end mb-4">
                <form action="FormLugar.jsp" method="get">
                    <button type="submit" class="btn btn-success me-2">
                        <span class="fw-bold fs-5">+</span> Nuevo Evento 
                    </button>
                </form>
            </div>
        </c:if>

      
        <div class="card p-3 mb-4">
            <form method="get" action="Lugares.jsp" class="row g-3">

               
                <div class="col-md-4">
                    <label class="form-label">Categoría</label>
                    <select name="categoria" class="form-select">
                        <option value="">Todas</option>
                        <option value="Deporte"   ${param.categoria == 'Deporte' ? 'selected' : ''}>Deporte</option>
                        <option value="Academico" ${param.categoria == 'Academico' ? 'selected' : ''}>Académico</option>
                        <option value="Cultural"  ${param.categoria == 'Cultural' ? 'selected' : ''}>Cultural</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label">Fecha</label>
                    <input type="date" name="fecha" class="form-control" value="${param.fecha}">
                </div>

                <div class="col-md-4 d-flex align-items-end">
                    <button class="btn btn-primary w-100" type="submit">Filtrar</button>
                </div>

            </form>
        </div>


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
                            <jsp:include page="../controller/CargarLugares.jsp" />
                            <c:forEach var="l" items="${lugaresData}">
                                <tr>
                                    <td>${l.id_lugar}</td>
                                    <td>${l.nombre}</td>
                                    <td>${l.descripcion}</td>
                                    <td>${l.categoria}</td>
                                    <td>${l.ubicacion}</td>
                                    <td>${l.aputs_valor}</td>
                                    <td>${l.fecha}</td>
                                    <td>
                                        <div class="d-flex">
                                            <c:if test="${sessionScope.rol eq 'Administrador' or sessionScope.rol eq 'Director'}">
                                                <form method="post" action="FormLugar.jsp">
                                                    <input type="hidden" name="id_lugar" value="${l.id_lugar}">
                                                    <button class="btn btn-sm me-2 btn-success">Actualizar</button>
                                                </form>
                                               <form method="post" action="../controller/EliminarLugar.jsp"
                                                    onsubmit="return confirm('¿Estás seguro de que deseas eliminar este lugar? Esta acción no se puede deshacer.');">
                                                    <input type="hidden" name="id_lugar" value="${l.id_lugar}">
                                                    <button class="btn btn-sm btn-danger me-2 ">Eliminar</button>
                                                </form>
                                            </c:if>
                                            <c:set var="usuarioInscrito" value="${lugaresUsuarioInscritoStatus[l.id_lugar]}" />
                                            <c:choose>
                                                <c:when test="${usuarioInscrito}">
                                                    <span class="badge bg-info me-2">Ya inscrito</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <form method="post" action="../controller/InscribirseEvento.jsp">
                                                        <input type="hidden" name="id_lugar" value="${l.id_lugar}">
                                                        <button class="btn btn-sm me-2 btn-success">Inscribirme</button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        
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
    <script src="../js/theme.js" defer></script>
</body>
</html>