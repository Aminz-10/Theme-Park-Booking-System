<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.math.BigDecimal" %>
<%@ page import="java.sql.*" %>
<%@ page import="Escape.DatabaseConnection" %>

<%
    Connection conn = null;
    PreparedStatement ticketTypeStmt = null;
    PreparedStatement packageStmt = null;
    ResultSet ticketTypes = null;
    ResultSet packages = null;
    
    try {
        // Initialize the database connection
        conn = DatabaseConnection.initializeDatabase();

        // Query to get ticket types
        String ticketTypeQuery = "SELECT * FROM TicketTypes";
        ticketTypeStmt = conn.prepareStatement(ticketTypeQuery);
        ticketTypes = ticketTypeStmt.executeQuery();

        // Query to get packages
        String packageQuery = "SELECT p.package_id, p.package_name, tp.age_group, tp.price FROM Packages p JOIN TicketPrices tp ON p.package_id = tp.package_id";
        packageStmt = conn.prepareStatement(packageQuery);
        packages = packageStmt.executeQuery();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ticket Booking</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    
    <style>
        body {
            font-family: Arial, sans-serif;
            padding-top: 40%;
        }
        .container {
            display: flex;
            max-width: 100%;
            margin: 0 auto;
            padding: 20px;
        }
        .left-section, .right-section {
            flex: 1;
            margin: 10px;
        }
        .ticket-type h2, .tickets h3, .visit-date label {
            margin-bottom: 10px;
        }
        .ticket-options {
            display: flex;
            flex-wrap: wrap;
        }
        .option {
            border: 1px solid #ccc;
            padding: 10px;
            margin: 5px;
            cursor: pointer;
            flex: 1 1 calc(50% - 10px);
            text-align: center;
        }
        .ticket {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 10px 0;
        }
        .quantity {
            display: flex;
            align-items: center;
        }
        .summary {
            border: 1px solid #ccc;
            padding: 20px;
        }
        .summary-header, .summary-body, .summary-footer {
            margin-bottom: 20px;
        }
        .totals p, .promo-code, .checkout-btn, .reset-btn {
            margin: 10px 0;
        }
        .summary {
            border: 1px solid #ccc;
            padding: 20px;
            border-radius: 10px;
        }
        .summary-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .summary-body {
            margin-top: 20px;
        }
        .summary-body .ticket-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #ccc;
        }
        .summary-body .ticket-item:last-child {
            border-bottom: none;
        }
        .totals {
            margin-top: 20px;
        }
        .totals p {
            display: flex;
            justify-content: space-between;
            margin: 5px 0;
        }
        .checkout-btn {
            display: block;
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
            font-size: 16px;
        }
        .checkout-btn:hover {
            background-color: #0056b3;
        }
        .reset-btn {
            display: block;
            width: 100%;
            padding: 10px;
            background-color: #6c757d;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
            font-size: 16px;
            margin-top: 10px;
        }
        .reset-btn:hover {
            background-color: #5a6268;
        }
    </style>
    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">
    <script src="test.js"></script>
</head>
<body>
<form action="BookingServlet" method="post">

    <div class="container">
        <div class="left-section">
            <div class="ticket-type">
                <h2>Ticket Type</h2>
                <div class="ticket-options">
					<% while(ticketTypes != null && ticketTypes.next()) { %>
					<label class="option">
					    <input type="radio" name="ticketTypeId" 
					           value="<%= ticketTypes.getInt("ticket_type_id") %>" 
					           data-typeid="<%= ticketTypes.getInt("ticket_type_id") %>" 
					           data-typename="<%= ticketTypes.getString("ticket_type_name") %>" 
					           <%= ticketTypes.getInt("ticket_type_id") == 1 ? "checked" : "" %>> 
					    <%= ticketTypes.getString("ticket_type_name") %>
					    <div><%= ticketTypes.getString("description") %></div>
					</label>
					<% } %>
                </div>
            </div>
            <div class="visit-date">
                <label for="visit-date">Visit Date</label>
                <input type="date" id="visit-date" name="visitDate" value="2024-06-07">
            </div>
            <div class="tickets">
                <h3>Tickets</h3>
                <% while(packages != null && packages.next()) {
                    String packageName = packages.getString("package_name");
                    String ageGroup = packages.getString("age_group");
                    double price = packages.getDouble("price");
                    int packageId = packages.getInt("package_id");
                %>
                <div class="ticket package-<%= packageId %>" style="display: none;">
                    <span><%= ageGroup %></span>
                    <span>RM<%= price %></span>
                    <div class="quantity">
                        <label for="<%= ageGroup.replaceAll("\\s+", "") %>Tickets">Qty:</label>
                        <input type="number" id="<%= ageGroup.replaceAll("\\s+", "") %>Tickets" name="quantity" value="0" min="0" data-price="<%= price %>" data-package="<%= packageId %>">
                        <input type="hidden" name="ageGroup" value="<%= ageGroup %>">
                        <input type="hidden" name="price" value="<%= price %>">
                        <input type="hidden" name="packageId" value="<%= packageId %>">
                    </div>
                </div>
                <% } %>
            </div>
            <div class="contact-info">
                <h2>Contact Info</h2>
                <div>
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" required>
                </div>
                <div>
                    <label for="email">Email Address:</label>
                    <input type="email" id="email" name="email" required>
                </div>
            </div>
            <div class="liability-waiver">
                <h2>Liability Waiver</h2>
                <div>
                    <label>
                        <input type="checkbox" id="liabilityWaiver" name="liabilityWaiver" required>
                        I have read this Liability Waiver, fully understand its terms, understand that I have given up substantial rights by selecting this checkbox, and do so freely and voluntarily without any inducement.
                    </label>
                </div>
            </div>
        </div>
        <div class="right-section">
            <div class="summary">
               <div class="summary-header">
					<div>
				        <h4>Ticket Type: <span id="selectedTicketType">Family & Friends</span></h4>
				        <p>Visit Date: <span id="selectedVisitDate">2024-06-07</span></p>
				    </div>
				</div>
                <div class="summary-body">
                    <div id="ticketSummaryItems">
                        <!-- Dynamically updated ticket items will go here -->
                    </div>
                </div>
                <div class="totals">
                    <p>Sub Total: <span id="subtotal">RM0.00</span></p>
                    <p>Discount: <span id="discount">RM0.00</span></p>
                    <p>State Gov't Entertainment Tax (5%): <span id="tax">RM0.00</span></p>
                    <p>Total: <span id="total">RM0.00</span></p>
                </div>
                <div class="summary-footer">
                    <div class="promo-code">
                        <input type="text" placeholder="Promo Code">
                        <button type="button">Apply</button>
                    </div>
                    <button type="submit" class="checkout-btn">Check Out</button>
                    <button type="reset" class="reset-btn">Reset</button>
                </div>
            </div>
        </div>
    </div>
</form>

<%
    // Close resources
    if (packages != null) packages.close();
    if (ticketTypes != null) ticketTypes.close();
    if (packageStmt != null) packageStmt.close();
    if (ticketTypeStmt != null) ticketTypeStmt.close();
    if (conn != null) conn.close();
%>
</body>
</html>
