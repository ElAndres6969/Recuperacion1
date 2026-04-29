<html>
<head>
    <meta charset="UTF-8">
    <title>Consultar Director</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
            text-align: center;
        }
        .container {
            background-color: white;
            padding: 40px;
            max-width: 500px;
            margin: 0 auto;
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        label {
            color: #555;
            font-weight: bold;
            text-align: left;
        }
        input {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            width: 100%;
        }
        .buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
        }
        button {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Consultar Peliculas</h1>
        <form action="consultar" method="post">
            <label for="director">Nombre del director:</label>
            <input type="text" id="director" name="director" required placeholder="Ej: Christopher Nolan">
            <div class="buttons">
                <button type="submit">Consultar</button>
                <form action="index.jsp">
        			<button>Inicio</button>
    			</form>
            </div>
        </form>
    </div>
</body>
</html>