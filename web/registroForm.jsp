<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <meta charset="UTF-8">
    <title>Registro de Usuario</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <h2>Formulario de Registro</h2>

    <form action="registro.jsp" method="POST">
        <label>Nombre Completo:</label>
        <input type="text" name="nombre" required>

        <label>Correo Electrónico:</label>
        <input type="email" name="email" required>

        <label>Contraseña:</label>
        <input type="password" name="password" required>

        <label>Rol asignado:</label>
        <select name="rol">
            <option value="Usuario">Usuario Estándar</option>
            <option value="Administrador">Administrador</option>
            <option value="Invitado">Invitado</option>
        </select>

        <button type="submit">Registrarme</button>
    </form>

    <br>
    <a href="index.jsp">¿Ya tienes cuenta? Volver al Login</a>
</body>
</html>