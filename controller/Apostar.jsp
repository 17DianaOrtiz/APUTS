<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<%
    String idApuesta = request.getParameter("id_apuesta");
    String idUsuario = (String) session.getAttribute("id_usuario");
%>

<sql:setDataSource var="ds" driver="com.mysql.jdbc.Driver"
    url="jdbc:mysql://localhost/tu_base"
    user="root" password=""/>

<sql:update dataSource="${ds}">
    INSERT INTO apuestas_usuarios (id_usuario, id_apuesta)
    VALUES (?, ?);
    <sql:param value="<%= idUsuario %>"/>
    <sql:param value="<%= idApuesta %>"/>
</sql:update>

<jsp:forward page="../pages/Lugares.jsp" />
