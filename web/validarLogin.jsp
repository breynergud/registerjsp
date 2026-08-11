<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ejemplo.modelo.Registro" %>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <meta charset="UTF-8">
    <title>Validando Login</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <%
        String emailIngresado = request.getParameter("email");
        String passIngresada = request.getParameter("password");
        List<Registro> listaUsuarios = (List<Registro>) session.getAttribute("listaUsuarios");

        boolean credencialesValidas = false;
        Registro usuarioLogueado = null;

        if (listaUsuarios != null) {
            for (Registro reg : listaUsuarios) {
                if (reg.getEmail().equalsIgnoreCase(emailIngresado) && reg.getPassword().equals(passIngresada)) {
                    credencialesValidas = true;
                    usuarioLogueado = reg;
                    break;
                }
            }
        }

        if (credencialesValidas) {
    %>
            <h2 class="msg-exito">¡Bienvenido, <%= usuarioLogueado.getNombre() %>!</h2>
            <p><strong>Rol:</strong> <%= usuarioLogueado.getRol() %></p>
            <p>Has iniciado sesión correctamente.</p>
            <br>
            <a href="index.jsp">Cerrar Sesión</a>
    <%
        } else {
    %>
            <h2 class="msg-error">Error: Credenciales incorrectas</h2>
            <p>El correo o la contraseña no coinciden con nuestros registros.</p>
            <br>
            <a href="index.jsp">Volver al Login</a> | <a href="registroForm.jsp">Registrarse</a>
    <%
        }
    %>
</body>
</html>