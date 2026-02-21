<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<meta http-equiv="content-type"
	content="text/html; charset=windows-1252">
	<meta name="Author" content="Code Mobile">
<title>Modificación de Datos</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

	<!-- 🔹 1. SI VIENE DEL FORM → HACER UPDATE -->
	<c:if test="${param.nombre != null}">

		<sql:update dataSource="jdbc/TesisTimeDB">
        UPDATE usuarios
        SET nombre = ?, apellido_paterno = ?, apellido_materno = ?, correo = ?, rol = ?
        WHERE id_usuario = ?;

        <sql:param value="${param.nombre}" />
			<sql:param value="${param.apellido_paterno}" />
			<sql:param value="${param.apellido_materno}" />
			<sql:param value="${param.correo}" />
			<sql:param value="${param.rol}" />
			<sql:param value="${param.id}" />
		</sql:update>

		<h3 style="color: green;">Usuario actualizado correctamente</h3>

	</c:if>

	<!-- 🔹 2. CONSULTA PARA MOSTRAR DATOS -->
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

					<div class="step">Modificación de Datos</div>
					<div class="instructions">Actualiza los campos necesarios</div> <br>

					<!-- 🔹 FORMULARIO --> <c:forEach var="fila"
						items="${usuario.rows}">

						<form method="post" action="cliente_update_form.jsp">

							<input type="hidden" name="id" value="${fila.id_usuario}">

							<table width="100%">
								<tbody>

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
										<td><input name="nombre" size="20" value="${fila.nombre}"
											required></td>
									</tr>

									<tr>
										<td align="right">Apellido Paterno:</td>
										<td><input name="apellido_paterno" size="20"
											value="${fila.apellido_paterno}" required></td>
									</tr>

									<tr>
										<td align="right">Apellido Materno:</td>
										<td><input name="apellido_materno" size="20"
											value="${fila.apellido_materno}" required></td>
									</tr>

									<tr>
										<td align="right">Correo Electrónico:</td>
										<td><input name="correo" size="50" value="${fila.correo}"
											required></td>
									</tr>

									<tr>
										<td align="right">Rol:</td>
										<td><input name="rol" size="20" value="${fila.rol}"
											required></td>
									</tr>

									<tr>
										<td colspan="2" align="center"><input
											value="Actualizar Datos" type="submit"></td>
									</tr>

								</tbody>
							</table>

						</form>

					</c:forEach> <br> <input value="Regresar"
					onclick="window.location='cliente_view.jsp?id=${param.id}'" type="button">

					<br>
				<br>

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