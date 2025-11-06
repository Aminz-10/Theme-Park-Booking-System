package Escape;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class UserServlet
 */
public class UserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserServlet() {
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
		 String action = request.getParameter("action");
	        Connection conn = null;
	        PreparedStatement pstmt = null;

	        try {
	            conn = DatabaseConnection.initializeDatabase();
	            
	            if ("create".equals(action)) {
	                String name = request.getParameter("name");
	                String email = request.getParameter("email");
	                String sql = "INSERT INTO Users (name, email) VALUES (?, ?)";
	                pstmt = conn.prepareStatement(sql);
	                pstmt.setString(1, name);
	                pstmt.setString(2, email);
	                pstmt.executeUpdate();
	            } else if ("delete".equals(action)) {
	                int userId = Integer.parseInt(request.getParameter("user_id"));
	                String sql = "DELETE FROM Users WHERE user_id = ?";
	                pstmt = conn.prepareStatement(sql);
	                pstmt.setInt(1, userId);
	                pstmt.executeUpdate();
	            } else if ("update".equals(action)) {
	                int userId = Integer.parseInt(request.getParameter("user_id"));
	                String name = request.getParameter("name");
	                String email = request.getParameter("email");
	                String sql = "UPDATE Users SET name = ?, email = ? WHERE user_id = ?";
	                pstmt = conn.prepareStatement(sql);
	                pstmt.setString(1, name);
	                pstmt.setString(2, email);
	                pstmt.setInt(3, userId);
	                pstmt.executeUpdate();
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        } finally {
	            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
	            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
	        }

	        response.sendRedirect("Table.jsp");
	    }
}