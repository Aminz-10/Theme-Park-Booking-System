package Escape;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import Escape.DatabaseConnection;

/**
 * Servlet implementation class EditPackageServlet
 */
public class EditPackageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditPackageServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 int packageId = Integer.parseInt(request.getParameter("packageId"));
	        String packageName = request.getParameter("packageName");
	        int minPersons = Integer.parseInt(request.getParameter("minPersons"));
	        try {
	            Connection conn = DatabaseConnection.initializeDatabase();
	            String query = "UPDATE Packages SET package_name = ?, min_persons = ? WHERE package_id = ?";
	            PreparedStatement pstmt = conn.prepareStatement(query);
	            pstmt.setString(1, packageName);
	            pstmt.setInt(2, minPersons);
	            pstmt.setInt(3, packageId);
	            pstmt.executeUpdate();
	            pstmt.close();
	            conn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        response.sendRedirect("Table.jsp");
	    }
	}