<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.math.BigDecimal" %>
<%@page import="java.sql.*"%>
<%@page import="Escape.DatabaseConnection"%>
<%
String monthYear = request.getParameter("monthYear");
if (monthYear == null) {
    out.println("Missing monthYear parameter");
    return;
}

Connection connec = null;
PreparedStatement pstmt = null;
ResultSet rs = null;
List<Map<String, Object>> packageReports = new ArrayList<>();
BigDecimal totalSales = BigDecimal.ZERO; // Declare totalSales outside the try block

try {
    connec = DatabaseConnection.initializeDatabase();

    String query = "SELECT P.package_name, COUNT(B.booking_id) AS total_bookings, SUM(BD.quantity) AS total_packages_sold, " +
                    "SUM(BD.quantity * BD.price_per_unit) AS total_package_price, COUNT(DISTINCT B.user_id) AS total_customers " +
                    "FROM Bookings B JOIN BookingDetails BD ON B.booking_id = BD.booking_id " +
                    "JOIN Packages P ON B.package_id = P.package_id " +
                    "WHERE DATE_FORMAT(B.booking_date, '%Y-%m') = ? GROUP BY P.package_name";
    pstmt = connec.prepareStatement(query);
    pstmt.setString(1, monthYear);
    rs = pstmt.executeQuery();

    while (rs.next()) {
        Map<String, Object> report = new HashMap<>();
        report.put("packageName", rs.getString("package_name"));
        report.put("totalBookings", rs.getInt("total_bookings"));
        report.put("totalPackagesSold", rs.getInt("total_packages_sold"));
        report.put("totalPackagePrice", rs.getBigDecimal("total_package_price"));
        report.put("totalCustomers", rs.getInt("total_customers"));
        packageReports.add(report);
    }

    rs.close();

    String salesQuery = "SELECT SUM(total_price) AS total_sales " +
                        "FROM Bookings " +
                        "WHERE DATE_FORMAT(booking_date, '%Y-%m') = ?";
    pstmt = connec.prepareStatement(salesQuery);
    pstmt.setString(1, monthYear);
    rs = pstmt.executeQuery();

    if (rs.next()) {
        totalSales = rs.getBigDecimal("total_sales");
    } else {
        // Debug: Print a message if no results are returned
        out.println("No sales data found for the specified month.<br>");
    }
    rs.close();

} catch (Exception e) {
    e.printStackTrace();
    out.println("Error: " + e.getMessage() + "<br>");
} finally {
    if (rs != null) try { rs.close(); } catch (Exception ignore) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception ignore) {}
    if (connec != null) try { connec.close(); } catch (Exception ignore) {}
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monthly Sales Report</title>
    <!-- Bootstrap CSS -->
    <link id="pagestyle" href="assets/css/soft-ui-dashboard.css?v=1.0.7" rel="stylesheet" />
    <style>
        .receipt-container { max-width: 600px; margin: auto; font-family: Arial, sans-serif; }
        .receipt-header { text-align: left; margin-bottom: 20px; display: flex; align-items: center; }
        .receipt-header img { max-width: 100px; margin-right: 20px; }
        .receipt-header h1 { margin: 0; font-size: 24px; }
        th, td{font-size: 10.5px;}
        .kad {
			  --bs-card-spacer-y: 1rem;
			  --bs-card-spacer-x: 1rem;
			  --bs-card-title-spacer-y: 0.5rem;
			  --bs-card-border-width: 0;
			  --bs-card-border-color: rgba(0, 0, 0, 0.125);
			  --bs-card-border-radius: 1rem;
			  --bs-card-inner-border-radius: 1rem;
			  --bs-card-cap-padding-y: 0.5rem;
			  --bs-card-cap-padding-x: 1rem;
			  --bs-card-cap-bg: #fff;
			  --bs-card-cap-color: ;
			  --bs-card-height: ;
			  --bs-card-color: ;
			  --bs-card-bg: #fff;
			  --bs-card-img-overlay-padding: 1rem;
			  --bs-card-group-margin: 0.75rem;
			  position: relative;
			  display: flex;
			  flex-direction: column;
			  min-width: 0;
			  height: var(--bs-card-height);
			  word-wrap: break-word;
			  background-color: var(--bs-card-bg);
			  background-clip: border-box;
			  border: var(--bs-card-border-width) solid var(--bs-card-border-color);
			  border-radius: var(--bs-card-border-radius);
			}
    </style>
</head>
<body>
    <div class="kad mb-4">
        <div class="table-container" style="padding: 1rem;">
            <div class="card-header pb-0">
                <div class="card-header receipt-header">
                    <img src="escape_logo.svg" class="navbar-brand-img h-100" alt="main_logo" width="10%">
                    <h1>Escape Theme Park</h1>
                </div>
                <div class="text-center mb-4">
                    <h3>Monthly Sales Report for <%= monthYear %></h3>
                </div>
                <table class="table table-bordered" style="border: 1px solid #ddd; border-collapse: collapse;">
                    <thead class="thead-light">
                        <tr>
                            <th scope="col">Package Name</th>
                            <th class="align-middle text-center" scope="col">Total Bookings</th>
                            <th class="align-middle text-center" scope="col">Total Customers</th>
                            <th class="align-middle text-center" scope="col">Total Packages Sold</th>
                            <th class="align-middle text-center" scope="col">Total Package Price (RM)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Map<String, Object> report : packageReports) { %>
                            <tr>
                                <td><%= report.get("packageName") %></td>
                                <td class="align-middle text-center"><%= report.get("totalBookings") %></td>
                                <td class="align-middle text-center"><%= report.get("totalCustomers") %></td>
                                <td class="align-middle text-center"><%= report.get("totalPackagesSold") %></td>
                                <td class="align-middle text-center"><%= report.get("totalPackagePrice") %></td>
                            </tr>
                        <% } %>
                        <tr>
                            <td colspan="4" class="text-right"><strong>Total Sales</strong></td>
                            <td class="align-middle text-center"><strong> RM <%= totalSales %></strong></td>
                        </tr>
                    </tbody>
                </table>
                <div class="text-center mt-4">
                    <button class="btn btn-primary" onclick="window.print()">Print</button>
                    <button class="btn btn-secondary" onclick="window.close()">Close</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
