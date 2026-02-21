<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html>
<html>
<head>
    <title>Prueba de Conexión - Tesistime</title>
    <link rel="stylesheet" href="style.css">
    <meta name="Author" content="Code Mobile">
</head>

<body>

<table border="0" cellpadding="0" cellspacing="0" width="800">
    <tbody>

        <!-- HEADER -->
        <tr>
            <td colspan="3" align="center" height="20">
                <!-- [[HEADER]] -->
                <h2>Verificación de Base de Datos - Equipo CodeMobile</h2>
            </td>
        </tr>

        <tr>
            <!-- MENU -->
            <td class="menu" align="center" valign="top" width="150">
                <!-- [[MENU]] -->
            </td>

            <td width="25"><br></td>

            <!-- CONTENIDO -->
            <td align="center" valign="top" width="625">

                <hr>

                <form method="get"
                      action="${pageContext.request.contextPath}/cliente_search.jsp">

                    <div class="step">Búsqueda de Usuarios</div>
                    <div class="instructions">
                        Ingresa un nombre para filtrar resultados
                    </div>

                    <br>

                    <!-- INPUT -->
                    <input name="pattern" size="10"
                           value="${param.pattern != null ? param.pattern : ''}">
                    <input type="submit" value="Buscar">

                    <!-- QUERY -->
                    <sql:query var="resultados" dataSource="jdbc/TesisTimeDB">
                        SELECT *
                        FROM usuarios
                        WHERE nombre LIKE ?;
                        <sql:param value="%${param.pattern}%" />
                    </sql:query>

                    <br><br>

                    <!-- TABLA -->
                    <table border="1" cellpadding="10" width="100%">
                        <tr class="form">
                            <th>Nombre</th>
                            <th>Correo</th>
                            <th>Rol</th>
                            <th>Acción</th>
                        </tr>

                        <c:forEach var="fila" items="${resultados.rows}">
                            <tr>
                                <td align="center">${fila.nombre}</td>
                                <td align="center">${fila.correo}</td>
                                <td align="center">${fila.rol}</td>
                                <td align="center">
                                    <input type="button" value="Ver"
                                           onclick="window.location='cliente_view.jsp?id=${fila.id_usuario}'">
                                </td>
                            </tr>
                        </c:forEach>
                    </table>
                </form>
                <br>
                <input value="Regresar" onclick="window.location='main.html'" type="button">

            </td>
        </tr>

        <!-- FOOTER -->
        <tr>
            <td colspan="3" align="center">
                <!-- [[FOOTER]] -->
                <hr>
            </td>
        </tr>

    </tbody>
</table>

</body>
</html>