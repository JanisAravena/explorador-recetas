<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle de Receta</title>
    <link rel="stylesheet" href="/css/estilos.css">
</head>
<body>
    <c:choose>
        <c:when test="${encontrada}">
            <h1>${nombre}</h1>
            <h2>Ingredientes</h2>
            <ul>
                <c:forEach var="ingrediente" items="${ingredientes}">
                    <li>${ingrediente}</li>
                </c:forEach>
            </ul>
        </c:when>
        <c:otherwise>
            <p class="mensaje-error">La receta no se encuentra en nuestra lista.</p>
        </c:otherwise>
    </c:choose>
    <a href="/recetas">Volver a la lista</a>
</body>
</html>
