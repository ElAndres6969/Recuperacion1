package controller;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

@WebServlet("/consultar")
public class ConsultaServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
                //obtenemos el nombre del director desde el formulario
        String director = request.getParameter("director");
        //creo el array para despues rellenarlo
        ArrayList<String> peliculas = new ArrayList<>();
        //hacemos la conexion a base de datos
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/cine", "root", "");
            //consulta
            PreparedStatement ps = con.prepareStatement(
                    "SELECT titulo FROM pelicula WHERE director = ?");
            ps.setString(1, director);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                peliculas.add(rs.getString("titulo"));
            }
        } catch (ClassNotFoundException|SQLException e) {
            e.printStackTrace();
        }
        //exportamos los datos
        request.setAttribute("peliculas", peliculas);
        request.setAttribute("director", director);
        RequestDispatcher rd = request.getRequestDispatcher("/resultado.jsp");
        rd.forward(request, response);
    }
}