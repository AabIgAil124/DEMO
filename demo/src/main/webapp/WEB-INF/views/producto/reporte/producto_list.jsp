<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Tabla de Tipos</title>
</head>
<body>
    <h1>Lista de Tipos de Producto</h1>
    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Fecha de Creación</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${tipoproductos}" var="tipo">
                <tr>
                    <td><c:out value="${tipo.id}" /></td>
                    <td><c:out value="${tipo.nombre}" /></td>
                    <td><c:out value="${tipo.fechaCreacion}" /></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>