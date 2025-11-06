package Escape;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import Escape.DatabaseConnection;

/**
 * Servlet implementation class DeleteUserServlet
 */
public class DeleteUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteUserServlet() {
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
        Connection conn = null;
        try {
            conn = DatabaseConnection.initializeDatabase();
            
            // Disable auto-commit to manage transactions
            conn.setAutoCommit(false);
            
            // Step 1: Delete from BookingDetails table
            String deleteBookingDetailsQuery = "DELETE FROM BookingDetails WHERE booking_id IN (SELECT booking_id FROM Bookings WHERE user_id = ?)";
            PreparedStatement pstmtBookingDetails = conn.prepareStatement(deleteBookingDetailsQuery);
            pstmtBookingDetails.setInt(1, userId);
            pstmtBookingDetails.executeUpdate();
            pstmtBookingDetails.close();
            
            // Step 2: Delete from Bookings table
            String deleteBookingsQuery = "DELETE FROM Bookings WHERE user_id = ?";
            PreparedStatement pstmtBookings = conn.prepareStatement(deleteBookingsQuery);
            pstmtBookings.setInt(1, userId);
            pstmtBookings.executeUpdate();
            pstmtBookings.close();
            
            // Step 3: Delete from Wristbands table
            String deleteWristbandsQuery = "DELETE FROM Wristbands WHERE user_id = ?";
            PreparedStatement pstmtWristbands = conn.prepareStatement(deleteWristbandsQuery);
            pstmtWristbands.setInt(1, userId);
            pstmtWristbands.executeUpdate();
            pstmtWristbands.close();
            
            // Step 4: Delete from Users table
            String deleteUserQuery = "DELETE FROM Users WHERE user_id = ?";
            PreparedStatement pstmtUser = conn.prepareStatement(deleteUserQuery);
            pstmtUser.setInt(1, userId);
            pstmtUser.executeUpdate();
            pstmtUser.close();
            
            // Commit the transaction
            conn.commit();
            
            // Redirect with success message
            response.sendRedirect("Table.jsp");
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback(); // Rollback in case of any error
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        } finally {
            try {
                if (conn != null) {
                    conn.setAutoCommit(true); // Restore auto-commit mode
                    conn.close();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }
}