<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.math.BigDecimal" %>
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
<html lang="en">

<head>
    <meta charset="utf-8">
    <link rel="icon" type="image/png" href="escape_logo.svg">
    <title>Escape Theme Park</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Nunito:wght@600;700;800&display=swap" rel="stylesheet">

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
   <style>
    .container { padding: 20px; }
    .left-section, .right-section { margin-bottom: 20px; }
    .right-section { border-left: 1px #ddd; padding-left: 20px; }
    .summary { border: 1px solid #ddd; padding: 20px; border-radius: 5px; }
    .summary-header { padding: 15px; border-bottom: 1px solid #ddd; border-radius: 5px 5px 0 0; }
    .summary-header h4, .summary-header p { margin: 0; }
    .summary-body { padding: 15px; }
    .summary-footer {padding: 15px; border-top: 1px solid #ddd; border-radius: 0 0 5px 5px; }
    .summary-footer .promo-code { display: flex; }
    .summary-footer .promo-code input { flex: 1; }
    .summary-footer .promo-code button { margin-left: 10px; }
    .totals p { display: flex; justify-content: space-between; margin: 0; }
    .checkout-btn { background-color: #0056b3; color: white; width: 100%; margin-top: 10px; }
    .reset-btn { color: #0056b3; width: 100%; margin-top: 10px; }
    .ticket-item { display: flex; justify-content: space-between; }
    .promo-code { margin-top: 10px; }
    .quantity { display: flex; justify-content: flex-end; align-items: center; }
    .quantity label { margin-right: 10px; }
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
</style>
</head>

<body>
    <!-- Spinner Start -->
    <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
        <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
            <span class="sr-only">Loading...</span>
        </div>
    </div>
    <!-- Spinner End -->

    <!-- Navbar & Hero Start -->
    <div class="container-fluid position-relative p-0">
        <nav class="navbar navbar-expand-lg navbar-light px-4 px-lg-5 py-3 py-lg-0">
            <a href="" class="navbar-brand p-0">
               <h1 class="text-primary m-0"><img src="img/escape_logo.svg" alt="Logo">	Escape</h1>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <div class="navbar-nav ms-auto py-0">
                    <a href="index.jsp" class="nav-item nav-link">Home</a>
					<a href="Packages.jsp" class="nav-item nav-link">Packages</a>
					<a href="Activities.jsp" class="nav-item nav-link">Activities</a>
                    <a href="Contact.jsp" class="nav-item nav-link">Contact</a>
                </div>
                <a href="#" class="btn btn-primary rounded-pill py-2 px-4 active">Buy Tickets</a>
            </div>
        </nav>

        <div class="container-fluid bg-primary py-5 mb-5 hero-header">
            <div class="container py-5">
                <div class="row justify-content-center py-5">
                    <div class="col-lg-10 pt-lg-5 mt-lg-5 text-center">
                        <h1 class="display-3 text-white animated slideInDown">Buy Tickets</h1>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb justify-content-center">
                                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                                <li class="breadcrumb-item text-white active" aria-current="page">Buy Tickets</li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Navbar & Hero End -->
        
    <!-- Buy Ticket -->
	<div class="container">
        <form action="BookingServlet" method="post">
            <div class="row">
                <div class="col-md-6 left-section wow fadeInLeft">
                    <div class="ticket-type">
                        <h2>Ticket Type</h2>
                        <div class="ticket-options">
                            <% while(ticketTypes != null && ticketTypes.next()) { %>
                            <label class="option form-check">
                                <input type="radio" class="form-check-input" name="ticketTypeId" 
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
                    <br>
                    <div class="visit-date">
                        <h3 for="visit-date">Visit Date</h3>
                        <input type="date" class="form-control" id="visit-date" name="visitDate" value="2024-06-07">
                    </div>
                    <br>
                    <div class="tickets">
                        <h3>Tickets</h3>
                        <% while(packages != null && packages.next()) {
                            String packageName = packages.getString("package_name");
                            String ageGroup = packages.getString("age_group");
                            double price = packages.getDouble("price");
                            int packageId = packages.getInt("package_id");
                        %>
                        <div class="ticket package-<%= packageId %>" style="display: none;">
                            <span><%= ageGroup %></span><br>
                            <span>RM<%= price %></span>
                            <div class="quantity form-group">
                                <label for="<%= ageGroup.replaceAll("\\s+", "") %>Tickets"></label>
                                <input type="number" class="form-control" id="<%= ageGroup.replaceAll("\\s+", "") %>Tickets" name="quantity" value="0" min="0" data-price="<%= price %>" data-package="<%= packageId %>">
                                <input type="hidden" name="ageGroup" value="<%= ageGroup %>">
                                <input type="hidden" name="price" value="<%= price %>">
                                <input type="hidden" name="packageId" value="<%= packageId %>">
                            </div>
                        </div>
                        <% } %>
                    </div>
                    <br>
                    <div class="contact-info">
                        <h2>Contact Info</h2>
                        <div class="form-group">
                            <label for="name">Name:</label>
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address:</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>
                    </div>
                    <br>
                    <div class="liability-waiver">
                        <h2>Liability Waiver</h2>
                        <div class="form-check">
                            <label class="form-check-label">
                                <input type="checkbox" class="form-check-input" id="liabilityWaiver" name="liabilityWaiver" required>
                                I have read this Liability Waiver, fully understand its terms, understand that I have given up substantial rights by selecting this checkbox, and do so freely and voluntarily without any inducement.
                            </label>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 right-section wow fadeInRight">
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
                                <input type="text" class="form-control" placeholder="Promo Code">
                                <button type="button" class="btn btn-primary">Apply</button>
                            </div>
                            <button type="submit" class="btn btn-success checkout-btn">Check Out</button>
                            <button type="reset" class="btn btn-danger reset-btn">Reset</button>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
	<!-- Buy Ticket -->

<%
    // Close resources
    if (packages != null) packages.close();
    if (ticketTypes != null) ticketTypes.close();
    if (packageStmt != null) packageStmt.close();
    if (ticketTypeStmt != null) ticketTypeStmt.close();
    if (conn != null) conn.close();
%>
    <!-- Footer Start -->
    <div class="container-fluid bg-dark text-light footer pt-5 mt-5 wow fadeIn" data-wow-delay="0.1s">
        <div class="container py-5">
            <div class="row g-5">
                <div class="col-lg-3 col-md-6">
					<img src="img/escape_white.svg" alt="Escape" width="50%">
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-white mb-3">Contact</h4>
                    <p class="mb-2"><i class="fa fa-map-marker-alt me-3"></i>828, Jalan Teluk Bahang, Teluk Bahang, 11050 Tanjung Bungah, Pulau Pinang</p>
                    <p class="mb-2"><i class="fa fa-phone-alt me-3"></i>+012 345 67890</p>
                    <p class="mb-2"><i class="fa fa-envelope me-3"></i>escape@gmail.com</p>
                    <div class="d-flex pt-2">
                        <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-twitter"></i></a>
                        <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-facebook-f"></i></a>
                        <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-white mb-3">Company</h4>
                    <a class="btn btn-link" href="Packages.jsp">Packages</a>
                    <a class="btn btn-link" href="Activities.jsp">Activities</a>
                    <a class="btn btn-link" href="#">Contact Us</a>
                    <a class="btn btn-link" href="Term.jsp">Terms & Condition</a>
                    <a class="btn btn-link" onclick="openReceipt()">Check Wristband Balance</a>
                </div>
                <div class="col-lg-3 col-md-6">
                    <h4 class="text-white mb-3">Business Hours</h4>
                    <p>Tue - Sun, 10am - 6pm<br><br>Closed on Mondays for safety maintenance</p>
                </div>
            </div>
        </div>
        <div class="container">
            <div class="copyright">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        &copy; <a class="border-bottom" href="#">Escape Theme Park</a>, All Right Reserved.

                        
                        Designed By <a class="border-bottom">7GL</a>
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        <div class="footer-menu">
                            <a href="index.jsp">Home</a>
                            <a href="sign-in.jsp">Admin</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Footer End -->

	<script>
	function openReceipt() {
        var url = 'Wristband.jsp?';
        var width = 800;
        var height = 600;
        var left = (screen.width / 2) - (width / 2);
        var top = (screen.height / 2) - (height / 2);
        window.open(url, 'Receipt', 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + width + ', height=' + height + ', top=' + top + ', left=' + left);
    }
	</script>
	
    <!-- Back to Top -->
    <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>


    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="lib/tempusdominus/js/moment.min.js"></script>
    <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="js/main.js"></script>
</body>

</html>