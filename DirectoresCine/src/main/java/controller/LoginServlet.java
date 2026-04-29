package controller;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {
				//obtenemos los datos del formulario
	    String u = req.getParameter("user");
	    String p = req.getParameter("pass");
	    boolean ok = false;

	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
			//hacemos la conexion a base de datos
	        try (Connection con = DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/cine", "root", "")) {
						//consulta
	            PreparedStatement ps = con.prepareStatement(
	                    "SELECT *  FROM admin WHERE usuario=? AND clave=?");
	            ps.setString(1, u);
	            ps.setString(2, p);
	            ResultSet rs = ps.executeQuery();
	            ok = rs.next();
	        }
	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace();
	    }
		//si encontramos el usuario en base de datos, redirigimos a admin.jsp, en caso contrario, recarga login.jsp
	    if (ok) {
	        req.setAttribute("usuario", u);
	        req.getRequestDispatcher("/admin.jsp").forward(req, resp);
	    } else {
	        req.setAttribute("error", "Usuario o contraseña incorrectas");
	        req.getRequestDispatcher("/login.jsp").forward(req, resp); 
	    }
	}
    }