package libros.pckg;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.pckg.Libro;

public class LibrosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        LibrosDAO dao = new LibrosDAO();

        if (action == null) {
            List<Libro> libroList = dao.getAllLibros();
            request.setAttribute("libroList", libroList);
            request.getRequestDispatcher("lista.jsp").forward(request, response);

        } else if (action.equals("Edit")) {
            String id = request.getParameter("id");
            Libro libro = dao.getLibroById(Integer.parseInt(id));

            if (libro != null) {
                request.setAttribute("libro", libro);
                request.getRequestDispatcher("registro.jsp").forward(request, response);
            } else {
                response.sendRedirect("LibrosServlet?mensaje=" + codificar("Libro no encontrado.") + "&tipo=danger");
            }

        } else if (action.equals("Delete")) {
            String id = request.getParameter("id");
            boolean eliminado = dao.deleteLibros(Integer.parseInt(id));

            if (eliminado) {
                response.sendRedirect("LibrosServlet?mensaje=" + codificar("Libro eliminado correctamente.") + "&tipo=success");
            } else {
                response.sendRedirect("LibrosServlet?mensaje=" + codificar("No se pudo eliminar el libro.") + "&tipo=danger");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("txtId");
        String nombre = request.getParameter("txtNombre");
        String descripcion = request.getParameter("txtDescripcion");
        String foto = request.getParameter("txtFoto");
        String precioTexto = request.getParameter("txtPrecio");

        if (nombre == null || nombre.trim().isEmpty()
                || descripcion == null || descripcion.trim().isEmpty()
                || foto == null || foto.trim().isEmpty()
                || precioTexto == null || precioTexto.trim().isEmpty()) {

            Libro libro = construirLibroDesdeFormulario(id, nombre, descripcion, foto, precioTexto);
            request.setAttribute("libro", libro);
            request.setAttribute("mensaje", "Todos los campos son obligatorios.");
            request.setAttribute("tipoMensaje", "danger");
            request.getRequestDispatcher("registro.jsp").forward(request, response);
            return;
        }

        int precio;

        try {
            precio = Integer.parseInt(precioTexto);
            if (precio <= 0) {
                Libro libro = construirLibroDesdeFormulario(id, nombre, descripcion, foto, precioTexto);
                request.setAttribute("libro", libro);
                request.setAttribute("mensaje", "El precio debe ser mayor que 0.");
                request.setAttribute("tipoMensaje", "danger");
                request.getRequestDispatcher("registro.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException ex) {
            Libro libro = construirLibroDesdeFormulario(id, nombre, descripcion, foto, precioTexto);
            request.setAttribute("libro", libro);
            request.setAttribute("mensaje", "El precio debe ser numérico.");
            request.setAttribute("tipoMensaje", "danger");
            request.getRequestDispatcher("registro.jsp").forward(request, response);
            return;
        }

        Libro libro = new Libro();
        libro.setNombre(nombre.trim());
        libro.setDescripcion(descripcion.trim());
        libro.setFoto(foto.trim());
        libro.setPrecio(precio);

        LibrosDAO dao = new LibrosDAO();

        if (id == null || id.trim().isEmpty()) {
            boolean insertado = dao.insertLibro(libro);

            if (insertado) {
                response.sendRedirect("LibrosServlet?mensaje=" + codificar("Libro agregado correctamente.") + "&tipo=success");
            } else {
                request.setAttribute("libro", libro);
                request.setAttribute("mensaje", "Ocurrió un error al agregar el libro.");
                request.setAttribute("tipoMensaje", "danger");
                request.getRequestDispatcher("registro.jsp").forward(request, response);
            }
        } else {
            libro.setId(Integer.parseInt(id));
            boolean actualizado = dao.updateLibro(libro);

            if (actualizado) {
                response.sendRedirect("LibrosServlet?mensaje=" + codificar("Libro actualizado correctamente.") + "&tipo=success");
            } else {
                request.setAttribute("libro", libro);
                request.setAttribute("mensaje", "Ocurrió un error al actualizar el libro.");
                request.setAttribute("tipoMensaje", "danger");
                request.getRequestDispatcher("registro.jsp").forward(request, response);
            }
        }
    }

    private String codificar(String texto) {
        return URLEncoder.encode(texto, StandardCharsets.UTF_8);
    }

    private Libro construirLibroDesdeFormulario(String id, String nombre, String descripcion, String foto, String precioTexto) {
        Libro libro = new Libro();

        if (id != null && !id.trim().isEmpty()) {
            try {
                libro.setId(Integer.parseInt(id));
            } catch (NumberFormatException ex) {
            }
        }

        libro.setNombre(nombre != null ? nombre : "");
        libro.setDescripcion(descripcion != null ? descripcion : "");
        libro.setFoto(foto != null ? foto : "");

        try {
            libro.setPrecio(Integer.parseInt(precioTexto));
        } catch (Exception ex) {
            libro.setPrecio(0);
        }

        return libro;
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}