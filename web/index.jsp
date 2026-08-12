<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <link rel="stylesheet" type="text/css" href="css/estilos.css">
        <meta charset="UTF-8">
        <title>Iniciar Sesión</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
    </head>


    <body>
        <h2>Iniciar Sesión</h2>

        <form action="validarLogin.jsp" method="POST">
            <label>Correo Electrónico:</label>
            <input type="email" name="email" required>

            <label>Contraseña:</label>
            <input type="password" name="password" required>

            <button type="submit">Ingresar</button>
        </form>

        <br>
        <hr>
        <p>¿No tienes una cuenta aún?</p>
        <a href="registroForm.jsp">dirigirse al Formulario de Registro</a>
    </body>

    </html>