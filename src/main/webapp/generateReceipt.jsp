<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="Escape.DatabaseConnection" %>
<%
    String bookingId = request.getParameter("booking_id");
    Map<String, Object> receiptData = new HashMap<>();
    List<Map<String, Object>> bookingDetailsList = new ArrayList<>();

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        conn = DatabaseConnection.initializeDatabase();
        stmt = conn.createStatement();

        String query = "SELECT u.name, u.email, b.booking_date, b.total_price, "
                     + "p.package_name, bd.age_group, bd.quantity, bd.price_per_unit "
                     + "FROM Users u "
                     + "JOIN Bookings b ON u.user_id = b.user_id "
                     + "JOIN BookingDetails bd ON b.booking_id = bd.booking_id "
                     + "JOIN Packages p ON b.package_id = p.package_id "
                     + "WHERE b.booking_id = " + bookingId;
        rs = stmt.executeQuery(query);

        boolean firstRow = true;
        while (rs.next()) {
            if (firstRow) {
                receiptData.put("name", rs.getString("name"));
                receiptData.put("email", rs.getString("email"));
                receiptData.put("booking_date", rs.getDate("booking_date"));
                receiptData.put("total_price", rs.getDouble("total_price"));
                receiptData.put("package_name", rs.getString("package_name"));
                firstRow = false;
            }
            Map<String, Object> detail = new HashMap<>();
            detail.put("age_group", rs.getString("age_group"));
            detail.put("quantity", rs.getInt("quantity"));
            detail.put("price_per_unit", rs.getDouble("price_per_unit"));
            bookingDetailsList.add(detail);
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
        if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
        if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Receipt</title>
    <link id="pagestyle" href="assets/css/soft-ui-dashboard.css?v=1.0.7" rel="stylesheet" />
    <script>
        function printReceipt() {
            window.print();
        }
    </script>
    <style>
        .receipt-container { max-width: 600px; margin: auto; font-family: Arial, sans-serif; }
        .receipt-header { text-align: left; margin-bottom: 20px; display: flex; align-items: center; }
        .receipt-header img { max-width: 100px; margin-right: 20px; }
        .receipt-header h1 { margin: 0; font-size: 24px; }
        .waiver { font-size: 0.8em; margin-top: 20px; }
        .waiver h5 { font-size: 1.2em; }
        .waiver p { font-size: 1em; }
    </style>
</head>
<body>
    <div class="card mb-4">
		<div class="table-container" style="padding: 1rem;">
		    <div class="card-header pb-0">
            <div class="card-header receipt-header">
                <img src="escape_logo.svg" class="navbar-brand-img h-100" alt="main_logo" width="10%">
                <h1>Escape Theme Park</h1>
            </div>
            <div class="text-center">
            <h5>RECEIPT</h5>
            </div>
            <div class="card-body">
                <div class="row mb-3">
                    <div class="col-sm-6"><strong>Name:</strong> <%= receiptData.get("name") %></div>
                    <div class="col-sm-6"><strong>Email:</strong> <%= receiptData.get("email") %></div>
                </div>
                <div class="row mb-3">
                    <div class="col-sm-6"><strong>Booking Date:</strong> <%= receiptData.get("booking_date") %></div>
                    <div class="col-sm-6"><strong>Package:</strong> <%= receiptData.get("package_name") %></div>
                </div>
                <table class="table table-bordered" style="border: 1px solid #ddd; border-collapse: collapse;">
                    <thead>
                        <tr>
                            <th class="align-middle text-center">Description</th>
                            <th class="align-middle text-center">Quantity</th>
                            <th class="align-middle text-center">Price per Unit (RM)</th>
                            <th class="align-middle text-center">Total (RM)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            double grandTotal = 0;
                            for (Map<String, Object> detail : bookingDetailsList) {
                                double total = (Integer)detail.get("quantity") * (Double)detail.get("price_per_unit");
                                grandTotal += total;
                        %>
                        <tr>
                            <td><%= detail.get("age_group") %></td>
                            <td class="align-middle text-center"><%= detail.get("quantity") %></td>
                            <td class="align-middle text-center"><%= detail.get("price_per_unit") %></td>
                            <td class="align-middle text-center"><%= total %></td>
                        </tr>
                        <% } %>
                        <tr>
                            <td colspan="3" class="text-right"><strong>Total Price</strong></td>
                            <td class="align-middle text-center"><strong>RM <%= grandTotal %></strong></td>
                        </tr>
                    </tbody>
                </table>
                <div class="text-center">
                    <button class="btn btn-primary" onclick="printReceipt()">Print</button>
                    <button class="btn btn-secondary" onclick="window.close()">Close</button>
                </div>
                <div class="waiver mt-4">
                    <h5>LIABILITY WAIVER</h5>
                    <p>I (the undersigned, for myself and on behalf of my group members, friends, crew, guests, accompanying minor(s), successors in title, permitted assignees [family and friends] and legal representatives) acknowledge, agree, and undertake the following by purchasing ESCAPE tickets or entering ESCAPE premises:</p>
                    <ul>
                        <li>I acknowledge that I am aware of the inherent dangers and risks involved by participating in ESCAPE’s facilities and services, and that my participation is voluntary.</li>
                        <li>I represent and warrant to ESCAPE that I am at least 18 years of age, acknowledge that I owe a duty of care towards any accompanying minor(s), and warrant to take all reasonable effort to ensure that the minor(s) comply with all the terms and safety instructions.</li>
                        <li>I acknowledge that minor(s) are exposed to a higher level of risk and thus, require extra care and protection from their respective guardian/parents.</li>
                        <li>I acknowledge that ESCAPE reserves the rights to refuse entry at any time in the event that I am required to do so, and I shall do so promptly.</li>
                        <li>I shall undertake to indemnify ESCAPE from any and all payments, expenses, costs, and legal fees resulting from any claims and liability with respect to any and all injury, disability, death, or loss or damage to person or property, whether arising from participating in ESCAPE’s facilities and/or services or my own negligent or reckless behaviour and actions.</li>
                        <li>I agree that I shall be solely responsible for all my belongings. I shall not hold ESCAPE responsible for any losses.</li>
                        <li>I agree to comply with ESCAPE’s terms and conditions, and obey all of ESCAPE’s park rules as well as all safety instructions, verbal and written, including any alterations and amendments to them.</li>
                        <li>I acknowledge and consent to ESCAPE and its affiliated advertising and/or marketing agencies to take, use, and/or reproduce photographs and films of myself for any purposes deemed suitable by ESCAPE.</li>
                        <li>I represent and warrant to ESCAPE that all details and particulars herein and/or given at any time to ESCAPE are true and correct.</li>
                    </ul>
                    <p><b>I HAVE READ THIS LIABILITY WAIVER, FULLY UNDERSTAND ITS TERMS, UNDERSTAND THAT I HAVE GIVEN UP SUBSTANTIAL RIGHTS BY SELECTING THIS CHECKBOX, AND DO SO FREELY AND VOLUNTARILY WITHOUT ANY INDUCEMENT.</b></p>
                </div>
            </div>
        </div>
    </div>
    </div>
</body>
</html>
