<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Mantenimiento</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
            text-align: center;
        }
        h1 {
            color: #333;
        }
        table {
            width: 90%;
            max-width: 1000px;
            margin: 20px auto;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        .actions form {
            display: inline;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        button.delete {
            background-color: #d9534f;
        }
        button.edit {
            background-color: #0275d8;
        }
        button.add {
            background-color: #5cb85c;
        }
        button:hover {
            opacity: 0.9;
        }
        .top-actions {
            max-width: 1000px;
            margin: 0 auto 10px auto;
            text-align: right;
        }
    </style>
</head>
<body>
    <h1>Mantenimiento de Peliculas</h1>
    <div class="top-actions">
        <form action="addMovie" method="get" style="display:inline-block;">
            <button class="add">Aniadir pelicula</button>
        </form>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Director</th>
                <th>Titulo</th>
                <th>Fecha</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${not empty peliculas}">
                <c:forEach var="p" items="${peliculas}">
                    <tr>
                        <td>${p.id}</td>
                        <td>${p.director}</td>
                        <td>${p.titulo}</td>
                        <td>${p.fecha}</td>
                        <td class="actions">
                    <form action="editMovie" method="get">
                        <input type="hidden" name="id" value="${p.id}">
                        <button type="submit" class="edit">Editar</button>
                    </form>
                    <form action="deleteMovie" method="get">
                        <input type="hidden" name="id" value="${p.id}">
                        <button type="submit" class="delete">Eliminar</button>
                    </form>
                </td>
            </tr>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <tr>
                    <td colspan="5" style="text-align:center; padding:20px;">No hay películas disponibles. Vuelve a cargar desde el servlet de mantenimiento.</td>
                </tr>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
    <div class="top-actions">
        <form action="admin.jsp" method="get" style="display:inline-block;">
            <button>Volver al Admin</button>
        </form>
        <form action="index.jsp" method="get" style="display:inline-block;">
            <button>Inicio</button>
        </form>
    </div>
</body>
</html>