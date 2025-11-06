<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, java.math.BigDecimal" %>
<%@ page import="Escape.DatabaseConnection" %>
<%
    String bookingId = request.getParameter("bookingId");
    String userId = request.getParameter("userId");

    // You can use the bookingId and userId as needed, for example, to fetch additional data from the database.
%>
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
                        out.println("<p>Balance for " + name + " is: " + balance + "</p>");
                    } else {
                        out.println("<p class='error'>Error: Name not found.</p>");
                    }
                } catch (Exception e) {
                    out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) {}
                    if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
                    if (conn != null) try { conn.close(); } catch (SQLException e) {}
                }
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
    
    
    <!-- Thank u Start -->
<div class="container-fluid contact py-5">
    <div class="container">
        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
            <h6 class="section-title bg-white text-center text-primary px-3">Thank you!</h6>
            <h1 class="mb-5">Thank you for booking with Us!</h1>
        </div>
        <div class="row g-5 align-items-center justify-content-center">
            <div class="col-lg-4 wow fadeInLeft d-flex justify-content-center" data-wow-delay="0.1s">
                <div class="bg-white rounded p-4">
                    <img src="img/thanku.png" alt="thankyou" width="100%">
                </div>
            </div>
            <div class="col-lg-8 wow fadeInRight d-flex flex-column align-items-center" data-wow-delay="0.1s">
                <div class="container text-center">
                    <h1>Booking Successful!</h1>
                    <p>Thank you for your booking. Please download the receipt and show it to us.</p>
                    <button class="btn bg-gradient-dark mb-0 btn-primary" onclick="openReceipt('<%= bookingId %>')">Generate Receipt</button>
                </div>
            </div>
            <div class="col-12 wow fadeInUp d-flex flex-column align-items-center" data-wow-delay="0.1s">
                <div class="rounded text-center">
                    <h2>Check Wristband Balance</h2>
                    <form id="balanceForm" method="post" action="javascript:void(0);">
                        <div class="col-12">
                            <div class="form-floating">
                                <input type="text" id="name" name="name" class="form-control" required>
                                <label for="name">Enter your name:</label>
                            </div>
                        </div><br>
                        <div class="col-12">
                            <button type="submit" class="btn btn-primary">Check Balance</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Thank u End -->

<!-- Modal -->
<div class="modal fade" id="balanceModal" tabindex="-1" aria-labelledby="balanceModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="balanceModalLabel">Wristband Balance</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" id="balanceModalBody">
                <!-- Balance info will be inserted here -->
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

    
    <script>
	document.getElementById("balanceForm").addEventListener("submit", function(event) {
	    event.preventDefault();
	    var name = document.getElementById("name").value;
	    var xhr = new XMLHttpRequest();
	    xhr.open("POST", "fetchBalance.jsp", true);
	    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
	    xhr.onreadystatechange = function () {
	        if (xhr.readyState === 4 && xhr.status === 200) {
	            document.getElementById("balanceModalBody").innerHTML = xhr.responseText;
	            var balanceModal = new bootstrap.Modal(document.getElementById('balanceModal'));
	            balanceModal.show();
	        }
	    };
	    xhr.send("name=" + encodeURIComponent(name));
	});
	</script>
    
    <script>
    function openReceipt(bookingId) {
        var url = 'generateReceipt.jsp?booking_id=' + bookingId;
        var width = 800;
        var height = 600;
        var left = (screen.width / 2) - (width / 2);
        var top = (screen.height / 2) - (height / 2);
        window.open(url, 'Receipt', 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + width + ', height=' + height + ', top=' + top + ', left=' + left);
    }
    </script>
    
    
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
    <script src="assets/js/soft-ui-dashboard.min.js?v=1.0.7"></script>
</body>

</html>