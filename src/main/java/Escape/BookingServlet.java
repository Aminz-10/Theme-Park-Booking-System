package Escape;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Escape.DatabaseConnection;

public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String name = request.getParameter("name");
        String email = request.getParameter("email");
        String visitDate = request.getParameter("visitDate");
        int ticketTypeId = Integer.parseInt(request.getParameter("ticketTypeId"));
        int packageId = Integer.parseInt(request.getParameter("ticketTypeId")); // This should be request.getParameter("packageId")
        String[] quantities = request.getParameterValues("quantity");
        String[] ageGroups = request.getParameterValues("ageGroup");
        String[] prices = request.getParameterValues("price");
        
        double subtotal = 0.0;
        for (int i = 0; i < quantities.length; i++) {
            int quantity = Integer.parseInt(quantities[i]);
            double price = Double.parseDouble(prices[i]);
            subtotal += quantity * price;
        }
        
        double tax = subtotal * 0.05; // 5% tax
        double totalPrice = subtotal + tax;

        Connection conn = null;
        PreparedStatement userStmt = null;
        PreparedStatement bookingStmt = null;
        PreparedStatement bookingDetailStmt = null;
        PreparedStatement wristbandStmt = null;

        try {
            conn = DatabaseConnection.initializeDatabase();

            // Check if user exists, otherwise create new user
            String userQuery = "SELECT user_id FROM Users WHERE email = ?";
            userStmt = conn.prepareStatement(userQuery);
            userStmt.setString(1, email);
            ResultSet rs = userStmt.executeQuery();

            int userId = 0;
            if (rs.next()) {
                userId = rs.getInt("user_id");
            } else {
                String insertUserQuery = "INSERT INTO Users (name, email) VALUES (?, ?)";
                userStmt = conn.prepareStatement(insertUserQuery, PreparedStatement.RETURN_GENERATED_KEYS);
                userStmt.setString(1, name);
                userStmt.setString(2, email);
                userStmt.executeUpdate();
                rs = userStmt.getGeneratedKeys();
                if (rs.next()) {
                    userId = rs.getInt(1);
                }
            }

            // Insert booking data
            String bookingQuery = "INSERT INTO Bookings (user_id, ticket_type_id, package_id, booking_date, total_price) VALUES (?, ?, ?, ?, ?)";
            bookingStmt = conn.prepareStatement(bookingQuery, PreparedStatement.RETURN_GENERATED_KEYS);
            bookingStmt.setInt(1, userId);
            bookingStmt.setInt(2, ticketTypeId);
            bookingStmt.setInt(3, packageId);
            bookingStmt.setString(4, visitDate);
            bookingStmt.setDouble(5, totalPrice);
            bookingStmt.executeUpdate();

            rs = bookingStmt.getGeneratedKeys();
            int bookingId = 0;
            if (rs.next()) {
                bookingId = rs.getInt(1);
            }

            // Insert booking details
            String bookingDetailQuery = "INSERT INTO BookingDetails (booking_id, age_group, quantity, price_per_unit) VALUES (?, ?, ?, ?)";
            bookingDetailStmt = conn.prepareStatement(bookingDetailQuery);

            for (int i = 0; i < quantities.length; i++) {
                int quantity = Integer.parseInt(quantities[i]);
                if (quantity > 0) {
                    bookingDetailStmt.setInt(1, bookingId);
                    bookingDetailStmt.setString(2, ageGroups[i]);
                    bookingDetailStmt.setInt(3, quantity);
                    bookingDetailStmt.setDouble(4, Double.parseDouble(prices[i]));
                    bookingDetailStmt.addBatch();
                }
            }

            bookingDetailStmt.executeBatch();

            // Create wristband with initial balance (assuming initial balance is 0.00)
            String wristbandQuery = "INSERT INTO Wristbands (user_id, balance_amount) VALUES (?, ?)";
            wristbandStmt = conn.prepareStatement(wristbandQuery);
            wristbandStmt.setInt(1, userId);
            wristbandStmt.setDouble(2, 0.00);
            wristbandStmt.executeUpdate();

            // Redirect to bookingSuccess.jsp with bookingId and userId
            response.sendRedirect("bookingSuccess.jsp?status=success&bookingId=" + bookingId + "&userId=" + userId);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("BuyTicket.jsp?status=error");
        } finally {
            try {
                if (bookingDetailStmt != null) bookingDetailStmt.close();
                if (bookingStmt != null) bookingStmt.close();
                if (userStmt != null) userStmt.close();
                if (wristbandStmt != null) wristbandStmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}