<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>

<%
    Integer idApuesta = Integer.parseInt(request.getParameter("id_apuesta"));
   Integer idUsuario = (Integer) session.getAttribute("id_usuario");
%>


<sql:update dataSource="${sistema}">
    INSERT INTO apuestas_usuarios (id_usuario, id_apuesta)
    VALUES (?, ?);
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="<%= idApuesta %>"/>
</sql:update>
<%
    response.sendRedirect("../pages/Apuestas.jsp");
%>