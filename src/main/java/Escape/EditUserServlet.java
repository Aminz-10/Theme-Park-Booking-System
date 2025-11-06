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
 * Servlet implementation class EditUserServlet
 */
public class EditUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditUserServlet() {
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
		 int userId = Integer.parseInt(request.getParameter("user_id"));
	        String name = request.getParameter("name");
	        String email = request.getParameter("email");
	        try {
	            Connection conn = DatabaseConnection.initializeDatabase();
	            String query = "UPDATE Users SET name = ?, email = ? WHERE user_id = ?";
	            PreparedStatement pstmt = conn.prepareStatement(query);
	            pstmt.setString(1, name);
	            pstmt.setString(2, email);
	            pstmt.setInt(3, userId);
	            pstmt.executeUpdate();
	            pstmt.close();
	            conn.close();
	            
	            // Redirect with success message
	            String successMessage = "User updated successfully";
	            response.sendRedirect("Table.jsp?success=" + successMessage);
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	}