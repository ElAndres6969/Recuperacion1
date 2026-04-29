<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>Login Administrador</title>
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
        form {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            display: inline-block;
        }
        input {
            display: block;
            margin: 10px auto;
            padding: 8px;
            width: 200px;
        }
        .error-message {
            color: #a94442;
            background-color: #f2dede;
            border: 1px solid #ebccd1;
            padding: 10px;
            border-radius: 6px;
            max-width: 360px;
            margin: 0 auto 15px auto;
            text-align: left;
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
    <h2>Login administrador</h2>
    <form action="login" method="post"> 
    		<label for="user">Usuario:</label>
            <input type="text" id="user" name="user" required>
            
            <label for="pass">Contraseña:</label>
            <input type="password" id="pass" name="pass" required>
            
            <div class="buttons">
                <button type="submit">Entrar</button>
                <button type="button" onclick="location.href='index.jsp'" style="background-color: #666;">Inicio</button>
            </div>
        </form>
</body>
</html>