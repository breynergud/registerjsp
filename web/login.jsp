<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>
</head>
<body>
    <h2>Iniciar Sesión</h2>

    <form action="validarLogin.jsp" method="POST">
        <label>Correo Electrónico:</label><br>
        <input type="email" name="email" required><br><br>

        <button type="submit">Ingresar</button>
    </form>

    <br>
    <a href="index.jsp">¿No tienes cuenta? Regístrate aquí</a>
</body>
</html>