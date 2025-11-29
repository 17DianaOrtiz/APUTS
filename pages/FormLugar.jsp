<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }

    // Obtener parámetro opcional para editar
    String idLugar = request.getParameter("id_lugar");
%>
<c:if test="${not empty param.id_lugar}">
    <jsp:include page="../controller/EditarLugar.jsp" />
</c:if>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>
        <c:choose>
            <c:when test="${not empty param.id_lugar}">Editar Lugar - APUTS</c:when>
            <c:otherwise>Crear Lugar - APUTS</c:otherwise>
        </c:choose>
    </title>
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

<div class="container mt-5">
    <div class="card mx-auto" style="max-width: 600px;">
        <div class="card-body">
            <h3 class="text-center text-primary mb-4">
                <c:choose>
                    <c:when test="${not empty param.id_lugar}">✏️ Editar Lugar</c:when>
                    <c:otherwise>➕ Crear Nuevo Lugar</c:otherwise>
                </c:choose>
            </h3>

         
            <form method="post"
                  action="<c:choose>
                              <c:when test='${not empty param.id_lugar}'>../controller/ActualizarLugar.jsp</c:when>
                              <c:otherwise>../controller/GuardarLugar.jsp</c:otherwise>
                          </c:choose>">

               
                <c:if test="${not empty param.id_lugar}">
                    <input type="hidden" name="id_lugar" value="${param.id_lugar}">
                </c:if>

          
                <div class="mb-3">
                    <label class="form-label">Nombre del Lugar</label>
                    <input type="text" name="nombre" class="form-control"
                           value="${lugar.nombre}" required>
                </div>

         
                <div class="mb-3">
                    <label class="form-label">Descripción</label>
                    <textarea name="descripcion" class="form-control" rows="3" required>${lugar.descripcion}</textarea>
                </div>

              
                <div class="mb-3">
                    <label class="form-label">Categoría</label>
                    <select name="categoria" class="form-select" required>
                        <option value="" disabled ${empty lugar.categoria ? 'selected' : ''}>Selecciona una categoría</option>
                        <option value="Académico" ${lugar.categoria == 'Academico' ? 'selected' : ''}>Académico</option>
                        <option value="Deportivo" ${lugar.categoria == 'Deportivo' ? 'selected' : ''}>Deportivo</option>
                        <option value="Cultural" ${lugar.categoria == 'Cultural' ? 'selected' : ''}>Cultural</option>
                        <option value="Bienestar" ${lugar.categoria == 'Bienestar' ? 'selected' : ''}>Bienestar</option>
                        
                    </select>
                </div>

                
                <div class="mb-3">
                    <label class="form-label">Ubicación</label>
                    <input type="text" name="ubicacion" class="form-control"
                           value="${lugar.ubicacion}" required>
                </div>

              
                <div class="mb-3">
                    <label class="form-label">Valor en APUTS</label>
                    <input type="number" name="aputs_valor" class="form-control"
                           value="${lugar.aputs_valor}" min="1" required>
                </div>

            
                <div class="mb-3">
                    <label class="form-label">Fecha</label>
                    <input type="datetime-local" name="fecha" class="form-control"
                    value="<fmt:formatDate value='${lugar.fecha}' pattern='yyyy-MM-dd\'T\'HH:mm' />" required>
                </div>

              
                <div class="d-flex justify-content-between mt-4">
                    <a href="Lugares.jsp" class="btn btn-secondary">Cancelar</a>
                    <button type="submit" class="btn btn-primary">
                        <c:choose>
                            <c:when test="${not empty param.id_lugar}">Actualizar</c:when>
                            <c:otherwise>Guardar</c:otherwise>
                        </c:choose>
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<footer class="text-center mt-5 mb-3 text-muted">
    © 2025 APUTS UTS — Sistema de seguimiento académico
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="../js/theme.js" defer></script>
</body>
</html>
