<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.math.BigDecimal" %>
<%@ page import="Escape.DatabaseConnection" %>

<%
    Connection connec = null;
    Statement stmt = null;
    ResultSet rs = null;
    List<Map<String, Object>> allMonthlySalesData = new ArrayList<>();

    try {
        connec = DatabaseConnection.initializeDatabase();
        stmt = connec.createStatement();

        // Query to fetch total sales for all months
        String salesQuery = "SELECT DATE_FORMAT(booking_date, '%Y-%m') AS month_year, SUM(total_price) AS total_sales " +
                            "FROM Bookings " +
                            "GROUP BY month_year " +
                            "ORDER BY month_year DESC";
        rs = stmt.executeQuery(salesQuery);

        while (rs.next()) {
            Map<String, Object> monthlySale = new HashMap<>();
            monthlySale.put("month_year", rs.getString("month_year"));
            monthlySale.put("total_sales", rs.getBigDecimal("total_sales"));
            allMonthlySalesData.add(monthlySale);
        }
        rs.close();

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
        if (connec != null) try { connec.close(); } catch (SQLException ignore) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Monthly Sales Report</title>
    <!-- Include your CSS and JS files here -->
    <link id="pagestyle" href="assets/css/soft-ui-dashboard.css?v=1.0.7" rel="stylesheet" />
    <style>
        .receipt-container { max-width: 600px; margin: auto; font-family: Arial, sans-serif; }
        .receipt-header { text-align: left; margin-bottom: 20px; display: flex; align-items: center; }
        .receipt-header img { max-width: 100px; margin-right: 20px; }
        .receipt-header h1 { margin: 0; font-size: 24px; }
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
            <div class="text-center">
            <h3>All Monthly Sales Report</h3>
        </div>
        <div class="card-body">
            <table class="table table-bordered" style="border: 1px solid #ddd; border-collapse: collapse;">
                <thead>
                    <tr>
                        <th class="align-middle text-center">Month-Year</th>
                        <th class="align-middle text-center">Total Sales (RM)</th>
                    </tr>
                    <% for (Map<String, Object> monthlySale : allMonthlySalesData) { %>
                    <tr>
                        <td class="align-middle text-center"><%= monthlySale.get("month_year") %></td>
                        <td class="align-middle text-center">RM <%= monthlySale.get("total_sales") %></td>
                    </tr>
                    <% } %>
                </thead>
            </table>
        </div>
        <div class="text-center mt-4">
                    <button class="btn btn-primary" onclick="window.print()">Print</button>
                    <button class="btn btn-secondary" onclick="window.close()">Close</button>
                </div>
    </div>
    </div>
    </div>
</body>
</html>
