<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="com.ejemplo.modelo.Registro" %>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
    <meta charset="UTF-8">
    <title>Resultado y Lista de Usuarios</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <h2>Procesamiento del Registro</h2>

    <%
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String rol = request.getParameter("rol");

        if (nombre != null && email != null && password != null && !nombre.trim().isEmpty()) {

            List<Registro> listaUsuarios = (List<Registro>) session.getAttribute("listaUsuarios");
            if (listaUsuarios == null) {
                listaUsuarios = new ArrayList<>();
            }

            Registro nuevoRegistro = new Registro(nombre, email, password, rol);
            listaUsuarios.add(nuevoRegistro);
            session.setAttribute("listaUsuarios", listaUsuarios);
    %>
            <p class="msg-exito">¡Usuario registrado exitosamente!</p>

            <% if ("Administrador".equals(rol)) { %>
                <p class="rol-admin">Nota: Este registro cuenta con privilegios de Administrador.</p>
            <% } else if ("Invitado".equals(rol)) { %>
                <p class="rol-invitado">Nota: Este registro cuenta con accesos de Invitado.</p>
            <% } else { %>
                <p class="rol-estandar">Nota: Registro asignado con perfil de Usuario estándar.</p>
            <% } %>

            <hr>
            <h3>Usuarios Registrados (Recorrido con Bucle 'for')</h3>

            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Nombre</th>
                        <th>Correo</th>
                        <th>Rol</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (int i = 0; i < listaUsuarios.size(); i++) {
                            Registro reg = listaUsuarios.get(i);
                    %>
                            <tr>
                                <td><%= (i + 1) %></td>
                                <td><%= reg.getNombre() %></td>
                                <td><%= reg.getEmail() %></td>
                                <td><%= reg.getRol() %></td>
                            </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>

            <br>
            <a href="index.jsp">Ir a Iniciar Sesión</a>

    <%
        } else {
    %>
            <p class="msg-error">Error: Los datos ingresados no son válidos.</p>
            <a href="registroForm.jsp">Volver a intentar</a>
    <%
        }
    %>
</body>
</html>