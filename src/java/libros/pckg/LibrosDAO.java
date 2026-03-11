package libros.pckg;

import database.pckg.Database;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.sql.*;
import model.pckg.Libro;

public class LibrosDAO {

    public List<Libro> getAllLibros() {
        try {
            List<Libro> libroList = new ArrayList<>();
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement pstat = conn.prepareStatement("SELECT * FROM libros;");
            ResultSet rs = pstat.executeQuery();

            while (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setNombre(rs.getString("nombre"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setFoto(rs.getString("foto"));
                libro.setPrecio(rs.getInt("precio"));
                libroList.add(libro);
            }

            db.Close();
            return libroList;
        } catch (SQLException ex) {
            System.getLogger(LibrosDAO.class.getName()).log(System.Logger.Level.ERROR, "Error al obtener los libros.", ex);
            return new ArrayList<>();
        }
    }

    public Libro getLibroById(int id) {
        try {
            Database db = new Database();
            Connection conn = db.getConnection();
            PreparedStatement pstat = conn.prepareStatement("SELECT * FROM libros WHERE id = ?;");
            pstat.setInt(1, id);

            ResultSet rs = pstat.executeQuery();

            if (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setNombre(rs.getString("nombre"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setFoto(rs.getString("foto"));
                libro.setPrecio(rs.getInt("precio"));
                db.Close();
                return libro;
            }

            db.Close();
            return null;
        } catch (SQLException ex) {
            System.getLogger(LibrosDAO.class.getName()).log(System.Logger.Level.ERROR, "Error al obtener el libro por id.", ex);
            return null;
        }
    }

    public boolean insertLibro(Libro libro) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            PreparedStatement pstat = conn.prepareStatement(
                    "INSERT INTO libros (nombre, descripcion, foto, precio) VALUES (?, ?, ?, ?);"
            );
            pstat.setString(1, libro.getNombre());
            pstat.setString(2, libro.getDescripcion());
            pstat.setString(3, libro.getFoto());
            pstat.setInt(4, libro.getPrecio());

            int filas = pstat.executeUpdate();
            db.Close();
            return filas > 0;

        } catch (SQLException ex) {
            System.getLogger(LibrosDAO.class.getName()).log(System.Logger.Level.ERROR, "Error al insertar el libro.", ex);
            return false;
        }
    }

    public boolean updateLibro(Libro libro) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            PreparedStatement pstat = conn.prepareStatement(
                    "UPDATE libros SET nombre=?, descripcion=?, foto=?, precio=? WHERE id=?;"
            );
            pstat.setString(1, libro.getNombre());
            pstat.setString(2, libro.getDescripcion());
            pstat.setString(3, libro.getFoto());
            pstat.setInt(4, libro.getPrecio());
            pstat.setInt(5, libro.getId());

            int filas = pstat.executeUpdate();
            db.Close();
            return filas > 0;
        } catch (SQLException ex) {
            System.getLogger(LibrosDAO.class.getName()).log(System.Logger.Level.ERROR, "Error al actualizar el libro.", ex);
            return false;
        }
    }

    public boolean deleteLibros(int id) {
        Database db = new Database();
        Connection conn = db.getConnection();

        try {
            PreparedStatement pstat = conn.prepareStatement("DELETE FROM libros WHERE id = ?;");
            pstat.setInt(1, id);

            int filas = pstat.executeUpdate();
            db.Close();
            return filas > 0;
        } catch (SQLException ex) {
            System.getLogger(LibrosDAO.class.getName()).log(System.Logger.Level.ERROR, "Error al eliminar el libro.", ex);
            return false;
        }
    }
}