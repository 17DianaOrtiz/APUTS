
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    // Redirección si no hay usuario en sesión
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>

<jsp:include page="../controller/CargarLugares.jsp" />
<jsp:include page="../controller/ApuestasUsuario.jsp" />
<jsp:include page="../controller/CargarDatos.jsp" />
<jsp:include page="../controller/CargarLogros.jsp" />

<%
    // Obtener el porcentaje desde la sesión
    Object porcentaje = session.getAttribute("aputsPorcentaje");
    int porc = 0;
    if (porcentaje != null) {
        porc = (int) Math.round(Double.parseDouble(porcentaje.toString()));
    }
    pageContext.setAttribute("porc", porc);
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
    <link rel="stylesheet" href="calendario.css">

    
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
    <script>
    const lugaresJS = [
        <c:forEach var="l" items="${lugaresData}" varStatus="x">
        {
            id: "${l.id_lugar}",
            titulo: "${fn:escapeXml(l.titulo)}",
            fecha: "${l.fecha}",
            cupos: "${l.cupos}",
            descripcion: "${fn:escapeXml(l.descripcion)}"
        }<c:if test="${!x.last}">,</c:if>
        </c:forEach>
    ];
</script>

  <script src="js/calendario.js"></script>



    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid px-4">

            <a class="navbar-brand fw-bold" href="PaginaPrincipal.jsp">
                <span class="logo-espacio"></span> 
                APUTS UTS
            </a>

            <div class="d-flex align-items-center">

                <button id="theme-toggle" class="btn btn-light-mode">🌙</button>
                
                <button class="btn btn-light-mode" data-bs-toggle="modal" data-bs-target="#calendarModal">📅</button>

                <span class="navbar-text me-3">👋 <c:out value="${sessionScope.usuario}" /></span>

                <form action="EditarPerfil.jsp" method="post" class="d-inline">
                    <button class="btn btn-outline-light me-2 btn-sm" type="submit">Editar Perfil</button>
                </form>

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
        <h2>Bienvenido al sistema de gestión de APUTS 🎓</h2>
        <p>Consulta tu progreso, inscríbete en actividades y gana logros.</p>
    </div>


     
    <div class="modal fade" id="calendarModal" tabindex="-1" aria-labelledby="calendarModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="calendarModalLabel">📅 Calendario de Actividades</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="card-text">Haz clic en un día para ver los lugares disponibles.</p>
                    <div id="calendar-container" class="mt-3">
                       
                    </div>
                </div>
            </div>
        </div>
    </div>


    
    <div class="container mt-5">

        
       <div class="card mb-4 text-center">
            <div class="card-body">
                <h4 class="mb-3">Tu Progreso de APUTS (96)</h4>
                <p><strong>Total APUTS:</strong> 
                    <c:out value="${sessionScope.total_aputs}" default="0" /> / 96
                </p>
                <p><strong>APUTS Faltantes:</strong> 
                    <c:out value="${sessionScope.aputsFaltantesSess}" default="96" />
                </p>
                <div class="progress mb-2">
                    <div class="progress-bar bg-info" role="progressbar" style="--progress-width: ${porc}%;" aria-valuenow="${porc}" aria-valuemin="0" aria-valuemax="100">
                        ${porc}%
                    </div>
                </div>
            </div>
        </div>


        <div class="card mb-4">
            <div class="card-body">
                <h4 class="card-title text-green">Estadísticas de APUTS</h4>
                <ul class="list-group list-group-flush">
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Promedio Semanal
                        <span class="badge bg-green rounded-pill"><c:out value="${sessionScope.promedioSemanalSess}" default="0" /></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Promedio Mensual
                        <span class="badge bg-green rounded-pill"><c:out value="${sessionScope.promedioMensualSess}" default="0" /></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Promedio Anual
                        <span class="badge bg-green rounded-pill"><c:out value="${sessionScope.promedioAnualSess}" default="0" /></span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        Promedio Semestral
                        <span class="badge bg-green rounded-pill"><c:out value="${sessionScope.promedioSemestralSess}" default="0" /></span>
                    </li>
                </ul>
            </div>
        </div>



        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-success">🎲 Mis Apuestas</h4>
                <div class="table-responsive mt-3">
                <table class="table table-striped align-middle">
                    <thead class="table-success">
                    <tr>
                        <th>ID</th>
                        <th>Título</th>
                        <th>Descripción</th>
                        <th>APUTS</th>
                        <th>Fecha</th>
                        <th>Tipo</th>
                        <th>Acción</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty apu}">
                        <c:forEach var="a" items="${apu}">
                            <tr>
                            <td>${a.id_apuesta}</td>
                            <td>${a.titulo}</td>
                            <td>${a.descripcion}</td>
                            <td>${a.aputs}</td>
                            <td>${a.fecha_apuesta}</td>
                            <td>
                                <c:choose>
                                <c:when test="${a.tipo eq 'Creador'}">
                                    <span class="badge bg-success">Creador</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-primary">Participante</span>
                                </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${a.estado_ganada == 0}">
                                        <c:choose>
                                            <c:when test="${a.tipo eq 'Creador'}">
                                                <form method="post" action="../controller/EliminarApuesta.jsp">
                                                    <input type="hidden" name="id_apuesta" value="${a.id_apuesta}">
                                                    <button class="btn btn-sm btn-danger"
                                                            onclick="return confirm('¿Eliminar esta apuesta?')">
                                                        Eliminar
                                                    </button>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <form method="post" action="../controller/SalirApuestas.jsp">
                                                    <input type="hidden" name="id_usuario" value="${sessionScope.id_usuario}">
                                                    <input type="hidden" name="id_apuesta" value="${a.id_apuesta}">
                                                    <button class="btn btn-sm btn-warning"
                                                            onclick="return confirm('¿Deseas salir de esta apuesta?')">
                                                        Salir
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-warning text-dark">Pagada</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            </tr>
                        </c:forEach>
                        </c:when>
                        <c:otherwise>
                        <tr><td colspan="7" class="text-center text-muted">No tienes apuestas registradas.</td></tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
                </div>
            </div>
            </div>



        <div class="card mb-5">
            <div class="card-body">
                <h4 class="card-title text-warning">🏅 Tus Logros</h4>
                <c:choose>
                    <c:when test="${not empty logros}">
                        <ul class="list-group mt-3">
                            <c:forEach var="l" items="${logros}">
                                <li class="list-group-item">
                                    <strong>${l.titulo}</strong> — ${l.descripcion}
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
    <script src="../js/theme.js" defer></script>
    <script src="calendario.js" defer></script>
</body>

</html>