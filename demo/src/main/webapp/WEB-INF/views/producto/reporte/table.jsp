<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Tabla de Tipos de Productos</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        h1 {
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>
    <h1>Tabla de Tipos de Productos</h1>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Fecha de Creación</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${tipoproductos}" var="tipoProducto">
                <tr>
                    <td><c:out value="${tipoProducto.id}"/></td>
                    <td><c:out value="${tipoProducto.nombre}"/></td>
                    <td><c:out value="${tipoProducto.fechaCreacion}"/></td>
                </tr>
            </c:forEach>
            <c:if test="${empty tipoproductos}">
                <tr>
                    <td colspan="3">No se encontraron tipos de producto para mostrar.</td>
                </tr>
            </c:if>
        </tbody>
    </table>

    <p><a href="/tipoproducto/list">Volver a la selección</a></p>
</body>
</html>