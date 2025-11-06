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
 * Servlet implementation class EditTicketPriceServlet
 */
public class EditTicketPriceServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public EditTicketPriceServlet() {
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
        int ticketPriceId = Integer.parseInt(request.getParameter("ticketPriceId"));
        String ageGroup = request.getParameter("ageGroup");
        double price = Double.parseDouble(request.getParameter("price"));
        try {
            Connection conn = DatabaseConnection.initializeDatabase();
            String query = "UPDATE TicketPrices SET age_group = ?, price = ? WHERE ticket_price_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, ageGroup);
            pstmt.setDouble(2, price);
            pstmt.setInt(3, ticketPriceId);
            pstmt.executeUpdate();
            pstmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("Table.jsp");
    }
}