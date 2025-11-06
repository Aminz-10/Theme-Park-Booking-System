<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, Escape.DatabaseConnection" %>
<%
    String name = request.getParameter("name");
    if (name != null && !name.isEmpty()) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DatabaseConnection.initializeDatabase();
            String sql = "SELECT w.balance_amount FROM Wristbands w JOIN Users u ON w.user_id = u.user_id WHERE u.name = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                double balance = rs.getDouble("balance_amount");
                out.println("Balance for " + name + " is: " + balance);
            } else {
                out.println("Error: Name not found.");
            }
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    } else {
        out.println("Error: Name is required.");
    }
%>
