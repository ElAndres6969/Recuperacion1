package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
//no funciona, me abstengo de hacer comentarios
@WebServlet("/mantenimiento")
public class MantenimientoServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Pelicula> peliculas = new ArrayList<>();
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/cine", "root", "")) {
            PreparedStatement ps = con.prepareStatement(
                    "SELECT id_pelicula, director, titulo, fecha FROM pelicula ORDER BY id_pelicula");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Pelicula p = new Pelicula();
                p.setId(rs.getInt("id_pelicula"));
                p.setDirector(rs.getString("director"));
                p.setTitulo(rs.getString("titulo"));
                p.setFecha(rs.getString("fecha"));
                peliculas.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        request.setAttribute("peliculas", peliculas);
        RequestDispatcher rd = request.getRequestDispatcher("/mantenimiento.jsp");
        rd.forward(request, response);
    }
}

 class Pelicula {
    private int id;
    private String director;
    private String titulo;
    private String fecha;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getDirector() { return director; }
    public void setDirector(String director) { this.director = director; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }
}