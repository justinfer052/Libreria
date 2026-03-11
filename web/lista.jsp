<%-- 
    Document   : lista
    Created on : 4 mar 2026, 7:40:36 p. m.
    Author     : justi
--%>

<%@page import="java.util.List"%>
<%@page import="model.pckg.Libro"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Inventario de Libros</title>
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
                            <a class="nav-link active" href="LibrosServlet">
                                Inicio
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="LibrosServlet">
                                Inventario
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="registro.jsp">
                                Agregar Libro
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-4">
            <%
                String mensaje = request.getParameter("mensaje");
                String tipo = request.getParameter("tipo");

                if (mensaje != null && !mensaje.isEmpty()) {
                    String clase = "success";

                    if ("danger".equals(tipo)) {
                        clase = "danger";
                    } else if ("warning".equals(tipo)) {
                        clase = "warning";
                    } else if ("info".equals(tipo)) {
                        clase = "info";
                    }
            %>
            <div id="mensajeAlerta" class="alert alert-<%= clase%> alert-dismissible fade show" role="alert">
                <%= mensaje%>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <%
                }
            %>

            <h2 class="mb-4 text-center">Inventario de Libros</h2>

            <div class="row">
                <%
                    List<Libro> libroList = (List<Libro>) request.getAttribute("libroList");
                    if (libroList != null && !libroList.isEmpty()) {
                        for (Libro libro : libroList) {
                %>
                <div class="col-md-4 col-lg-3 mb-4">
                    <div class="card shadow h-100">
                        <img src="<%= (libro.getFoto() != null && !libro.getFoto().isEmpty()) ? libro.getFoto() : "https://via.placeholder.com/300x400?text=Sin+imagen"%>"
                             class="card-img-top"
                             alt="Imagen del libro"
                             style="height: 300px; object-fit: cover;">

                        <div class="card-body d-flex flex-column">
                            <h5 class="card-title">
                                <%= libro.getNombre()%>
                            </h5>
                            <p class="card-text">
                                <strong>Precio:</strong> ₡<%= libro.getPrecio()%><br>
                                <strong>Descripción:</strong><br>
                                <%= libro.getDescripcion()%>
                            </p>

                            <div class="mt-auto">
                                <a href="LibrosServlet?action=Edit&id=<%= libro.getId()%>"
                                   class="btn btn-primary btn-sm">
                                    Editar
                                </a>
                                <button class="btn btn-danger btn-sm"
                                        data-bs-toggle="modal"
                                        data-bs-target="#deleteModal"
                                        onclick="setDeleteId(<%= libro.getId()%>)">
                                    Eliminar
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                    }
                } else {
                %>
                <div class="col-12">
                    <div class="alert alert-warning text-center">
                        No hay libros registrados.
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        </div>

        <div class="modal fade" id="deleteModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">Confirmar eliminación</h5>
                        <button type="button"
                                class="btn-close btn-close-white"
                                data-bs-dismiss="modal">
                        </button>
                    </div>
                    <div class="modal-body">
                        ¿Está seguro que desea eliminar este libro?
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-secondary" data-bs-dismiss="modal">
                            Cancelar
                        </button>
                        <a id="confirmDeleteBtn" class="btn btn-danger">
                            Sí, eliminar
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <script>
            function setDeleteId(id) {
                document.getElementById("confirmDeleteBtn").href =
                        "LibrosServlet?action=Delete&id=" + id;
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