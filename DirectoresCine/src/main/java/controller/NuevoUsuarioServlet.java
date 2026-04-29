package controller;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;


@WebServlet("/nuevoUsuario")
public class NuevoUsuarioServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {
                //obtenemos los datos del formulario
	    String usuario = req.getParameter("usuario");
	    String clave = req.getParameter("clave");
	    
	    boolean exito = false;
	    String mensaje = "";

	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");  
            //hacemos la conexion a base de datos
	        try (Connection con = DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/cine", "root", "")) {
	            //miramos a ver si el usuario ya existe
	            PreparedStatement psCheck = con.prepareStatement(
	                    "SELECT * FROM admin WHERE usuario=?");
	            psCheck.setString(1, usuario);
	            ResultSet rsCheck = psCheck.executeQuery();
	            
	            if (rsCheck.next()) {
	                mensaje = "El usuario ya existe";
	            } else {
                    //en caso de que no exista, creamos el usuario
	                PreparedStatement psInsert = con.prepareStatement(
	                        "INSERT INTO admin (usuario, clave) VALUES (?, ?)");
	                psInsert.setString(1, usuario);
	                psInsert.setString(2, clave);
	                
	                int resultado = psInsert.executeUpdate();
	                if (resultado > 0) {
	                    exito = true;
	                    mensaje = "Usuario creado exitosamente";
	                } else {
	                    mensaje = "Error al crear el usuario";
	                }
	            }
	        }
	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace();
	        mensaje = "Error en la base de datos: " + e.getMessage();
	    }

	    if (exito) {
	        req.setAttribute("mensaje", mensaje);
	        req.getRequestDispatcher("/admin.jsp").forward(req, resp);
	    } else {
	        req.setAttribute("error", mensaje);
	        req.getRequestDispatcher("/nuevoUsuario.jsp").forward(req, resp);
	    }
	}
    }
