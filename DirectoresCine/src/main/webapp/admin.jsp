<html>
<head>
    <title>Panel de Administracion</title>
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
        }
        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Panel de Administracion</h1>
    <p>Bienvenido al panel de administracion.</p>
    <form action="mantenimiento">
        <button>Mantenimiento</button>
    </form>
    <form action="nuevoUsuario.jsp">
        <button>Nuevo Usuario</button>
    </form>
    <form action="index.jsp">
        <button>Inicio</button>
    </form>
</body>
</html>