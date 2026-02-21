<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.naming.*, javax.sql.*, java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Prueba de Conexión - Tesistime</title>
    <meta name="Author" content="Code Mobile">
</head>
<body>
    <h2>Verificación de Base de Datos - Equipo CodeMobile</h2>
    <%
        try {
            Context initContext = new InitialContext();
            Context envContext  = (Context)initContext.lookup("java:/comp/env");
            DataSource ds = (DataSource)envContext.lookup("jdbc/TesisTimeDB");
            Connection con = ds.getConnection();
            
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT nombre, rol FROM usuarios");
            
            out.println("<table border='1'><tr><th>Nombre</th><th>Rol</th></tr>");
            while(rs.next()) {
                out.println("<tr><td>" + rs.getString("nombre") + "</td><td>" + rs.getString("rol") + "</td></tr>");
            }
            out.println("</table>");
            
            con.close();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error de conexión: " + e.getMessage() + "</p>");
            e.printStackTrace(new java.io.PrintWriter(out));
        }
    %>
</body>
</html>