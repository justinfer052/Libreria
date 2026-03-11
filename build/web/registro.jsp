<%-- 
    Document   : registro
    Created on : 4 mar 2026, 7:40:36 p. m.
    Author     : justi
--%>

<%@page import="model.pckg.Libro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registro de Libros</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </head>

    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="LibrosServlet">
                    📚 Librería Virtual
                </a>
                <button class="navbar-toggler"
                        type="button"
                        data-bs-toggle="collapse"
                        data-bs-target="#navbarSupportedContent">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="LibrosServlet">
                                Inicio
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="LibrosServlet">
                                Inventario
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="registro.jsp">
                                Agregar libro
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <%
            Libro libro = (Libro) request.getAttribute("libro");
            boolean esEdicion = (libro != null);

            String mensaje = (String) request.getAttribute("mensaje");
            String tipoMensaje = (String) request.getAttribute("tipoMensaje");
            String clase = "danger";

            if ("warning".equals(tipoMensaje)) {
                clase = "warning";
            } else if ("info".equals(tipoMensaje)) {
                clase = "info";
            } else if ("success".equals(tipoMensaje)) {
                clase = "success";
            }
        %>

        <div class="container mt-5" style="max-width: 600px;">
            <h2 class="text-center mb-4">
                <%= esEdicion ? "Editar libro" : "Agregar libro"%>
            </h2>

            <%
                if (mensaje != null && !mensaje.isEmpty()) {
            %>
            <div id="mensajeAlerta" class="alert alert-<%= clase%> alert-dismissible fade show" role="alert">
                <%= mensaje%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <%
                }
            %>

            <div class="card shadow">
                <div class="card-header">
                    <h5 class="mb-0">
                        <%= esEdicion ? "Formulario de edición" : "Formulario de registro"%>
                    </h5>
                </div>
                <div class="card-body">
                    <form id="libroForm" method="POST" action="LibrosServlet">
                        <input type="hidden" name="txtId"
                               value="<%= esEdicion ? libro.getId() : ""%>"/>

                        <div class="mb-3">
                            <label for="txtNombre" class="form-label">Nombre</label>
                            <input type="text"
                                   class="form-control"
                                   name="txtNombre"
                                   id="txtNombre"
                                   placeholder="Ingrese el nombre del libro"
                                   value="<%= esEdicion ? libro.getNombre() : ""%>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label for="txtPrecio" class="form-label">Precio (₡)</label>
                            <input type="number"
                                   class="form-control"
                                   name="txtPrecio"
                                   id="txtPrecio"
                                   placeholder="Ingrese el precio"
                                   value="<%= esEdicion ? libro.getPrecio() : ""%>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label for="txtFoto" class="form-label">URL de la imagen</label>
                            <input type="text"
                                   class="form-control"
                                   name="txtFoto"
                                   id="txtFoto"
                                   placeholder="Pegue aquí la URL de la imagen"
                                   value="<%= esEdicion ? libro.getFoto() : ""%>"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label for="txtDescripcion" class="form-label">Descripción</label>
                            <textarea class="form-control"
                                      name="txtDescripcion"
                                      id="txtDescripcion"
                                      rows="5"
                                      placeholder="Ingrese la descripción del libro"
                                      required><%= esEdicion ? libro.getDescripcion() : ""%></textarea>
                        </div>

                        <button type="button"
                                class="btn btn-primary w-100"
                                data-bs-toggle="modal"
                                data-bs-target="#confirmModal"
                                onclick="prepararConfirmacion()">
                            <%= esEdicion ? "Actualizar" : "Guardar"%>
                        </button>

                        <a class="btn btn-outline-secondary w-100 mt-2" href="LibrosServlet">
                            Volver al inventario
                        </a>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal fade" id="confirmModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-warning">
                        <h5 class="modal-title">Confirmar acción</h5>
                        <button type="button"
                                class="btn-close"
                                data-bs-dismiss="modal">
                        </button>
                    </div>
                    <div class="modal-body" id="confirmMessage">
                        ¿Está seguro que desea realizar esta acción?
                    </div>
                    <div class="modal-footer">
                        <button type="button"
                                class="btn btn-secondary"
                                data-bs-dismiss="modal">
                            Cancelar
                        </button>
                        <button type="button"
                                class="btn btn-primary"
                                onclick="enviarFormulario()">
                            Sí, continuar
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function prepararConfirmacion() {
                const txtId = document.querySelector('input[name="txtId"]').value;
                const mensaje = document.getElementById("confirmMessage");

                if (txtId === null || txtId === "") {
                    mensaje.innerHTML = "¿Está seguro que desea agregar este libro?";
                } else {
                    mensaje.innerHTML = "¿Está seguro que desea actualizar este libro?";
                }
            }

            function enviarFormulario() {
                document.getElementById("libroForm").submit();
            }

            setTimeout(function () {
                let alerta = document.getElementById("mensajeAlerta");
                if (alerta) {
                    let bsAlert = bootstrap.Alert.getOrCreateInstance(alerta);
                    bsAlert.close();
                }
            }, 5000);
        </script>
    </body>
</html>