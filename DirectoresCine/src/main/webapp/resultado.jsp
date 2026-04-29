<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>Resultados de Consulta</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
            text-align: center;
        }
        h2 {
            color: #333;
        }
        ul {
            list-style-type: none;
            padding: 0;
        }
        li {
            background-color: white;
            margin: 10px;
            padding: 10px;
            border-radius: 4px;
            box-shadow: 0 0 5px rgba(0,0,0,0.1);
        }
        form {
            margin: 20px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            margin: 5px;
        }
        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
	<h2>Peliculas de ${director}</h2>
	<c:if test="${empty peliculas}">
    No existe ese director.
</c:if>
	<c:if test="${not empty peliculas}">
		<ul>
			<c:forEach var="p" items="${peliculas}">
				<li>${p}</li>
			</c:forEach>
		</ul>
	</c:if>
	<form action="consultar.jsp">
		<button>Otra consulta</button>
	</form>
	<form action="index.jsp">
		<button>Inicio</button>
	</form>
</body>
</html>