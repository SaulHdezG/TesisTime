<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@taglib uri="http://java.sun.com/jsp/jstl/core"
prefix="c" %> <%@taglib uri="http://java.sun.com/jsp/jstl/sql"
prefix="sql"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<meta http-equiv="Content-Type"
	content="text/html; charset=windows-1252">
<meta name="Author" content="Code Mobile">
<title>Detalle del Cliente</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

	<!-- 🔹 Consulta -->
	<sql:query var="usuario" dataSource="jdbc/TesisTimeDB">
	    SELECT * FROM usuarios WHERE id_usuario = ?;
	    <sql:param value="${param.id}" />
	</sql:query>

	<table border="0" cellpadding="0" cellspacing="0" width="800">
		<tbody>

			<tr>
				<td colspan="3" align="center" height="20">
					<!-- [[HEADER]] -->
				</td>
			</tr>

			<tr>

				<td class="menu" align="center" valign="top" width="150">
					<!-- [[MENU]] -->
				</td>

				<td width="25"><br></td>

				<td align="center" valign="top" width="625">

					<form>

						<div class="step">Detalle del Usuario</div>
						<div class="instructions">Información del usuario
							seleccionado</div>
						<br>

						<!-- 🔹 Mostrar datos -->
						<c:forEach var="fila" items="${usuario.rows}">

							<table width="100%">
								<tr class="form">
									<td colspan="2" align="center">
										<div class="label">Datos Generales</div>
									</td>
								</tr>

								<tr>
									<td align="right">Id:</td>
									<td>${fila.id_usuario}</td>
								</tr>

								<tr>
									<td align="right">Nombre:</td>
									<td>${fila.nombre}</td>
								</tr>
								<tr>
									<td align="right">Apellido Paterno:</td>
									<td>${fila.apellido_paterno}</td>
								</tr>
								<tr>
									<td align="right">Apellido Materno:</td>
									<td>${fila.apellido_materno}</td>
								</tr>

								<tr>
									<td align="right">Correo:</td>
									<td>${fila.correo}</td>
								</tr>

								<tr>
									<td align="right">Rol:</td>
									<td>${fila.rol}</td>
								</tr>

							</table>

							<br>

							<!-- 🔹 Contacto (ejemplo) -->
							<table width="100%">
								<tr class="form">
									<td colspan="3" align="center">
										<div class="label">Contactos</div>
									</td>
								</tr>

								<tr class="form">
									<td align="center">Correo</td>
									<td align="center">Teléfono</td>
									<td align="center">Celular</td>
								</tr>

								<tr>
									<td align="center">${fila.correo}</td>
									<td align="center">--</td>
									<td align="center">--</td>
								</tr>

							</table>

						</c:forEach>

						<br> <input value="Modificar Datos"
							onclick="window.location='cliente_update_form.jsp?id=${param.id}'"
							type="button"> <input value="Obtener XML" type="button">

						<br>
						<br> <input value="Regresar"
							onclick="window.location='cliente_search.jsp?'" type="button">

					</form> <br>

				</td>
			</tr>

			<tr>
				<td colspan="3" align="center">
					<!-- [[FOOTER]] -->
				</td>
			</tr>

		</tbody>
	</table>

</body>
</html>