<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // Verificar sesión
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Crear Apuesta - APUTS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../styles/PaginaPrincipal.css">
    <link rel="stylesheet" href="../styles/dark-mode.css">
</head>
<body >
    <script>
        (function() {
            var theme = localStorage.getItem('theme');
            if (theme === 'dark') {
                document.body.classList.add('dark-mode');
            }
        })();
    </script>

<div class="container mt-5">
    <h2 class="mb-4 text-center">➕ Crear Nueva Apuesta</h2>

    <form method="post" action="../controller/GuardarApuesta.jsp">
        <div class="mb-3">
            <label class="form-label">Título</label>
            <input type="text" name="titulo" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Descripción</label>
            <textarea name="descripcion" class="form-control" rows="3" required></textarea>
        </div>
        
        <div class="mb-3">
            <label for="fecha_vencimiento" class="form-label">Fecha de Vencimiento</label>
            <input type="datetime-local" class="form-control" id="fecha_vencimiento" name="fecha_vencimiento" required>
        </div>

        <button type="submit" class="btn btn-primary">Guardar Apuesta</button>
        <a href="Apuestas.jsp" class="btn btn-secondary">Cancelar</a>
    </form>
</div>


<script src="../js/theme.js" defer></script>
</body>
</html>
