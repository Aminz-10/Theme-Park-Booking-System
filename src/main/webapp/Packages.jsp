<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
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
    <style>
	    .destination .tab-class .nav-item a.active {
	    background: var(--bs-primary) !important;
	}
		.destination .tab-class .nav-item {
	    padding: 0 0 20px 0;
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
					<a href="#" class="nav-item nav-link active">Packages</a>
					<a href="Activities.jsp" class="nav-item nav-link">Activities</a>
                    <a href="Contact.jsp" class="nav-item nav-link">Contact</a>
                </div>
                <a href="BuyTicket.jsp" class="btn btn-primary rounded-pill py-2 px-4">Buy Tickets</a>
            </div>
        </nav>

        <div class="container-fluid bg-primary py-5 mb-5 hero-header">
            <div class="container py-5">
                <div class="row justify-content-center py-5">
                    <div class="col-lg-10 pt-lg-5 mt-lg-5 text-center">
                        <h1 class="display-3 text-white animated slideInDown">Packages</h1>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb justify-content-center">
                                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                                <li class="breadcrumb-item text-white active" aria-current="page">Packages</li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Navbar & Hero End -->
    
    <!-- Packages Start -->
	<div class="container-fluid destination py-5">
	        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	                <h6 class="section-title bg-white text-center text-primary px-3">Tickets</h6>
	                <h1 class="mb-5">Tickest Packages</h1>
	            </div>
	        <div class="container">
	            <div class="tab-class text-center">
	                <ul class="nav nav-pills d-inline-flex justify-content-center mb-5">
	                    <li class="nav-item">
	                        <a class="d-flex mx-3 py-2 border border-primary bg-light rounded-pill active" data-bs-toggle="pill" href="#tab-1">
	                            <span class="text-dark" style="width: 150px;">Family & Friends</span>
	                        </a>
	                    </li>
	                    <li class="nav-item">
	                        <a class="d-flex mx-3 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-2">
	                            <span class="text-dark" style="width: 150px;">School Groups</span>
	                        </a>
	                    </li>
	                    <li class="nav-item">
	                        <a class="d-flex mx-3 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-3">
	                            <span class="text-dark" style="width: 150px;">Team Building</span>
	                        </a>
	                    </li>
	                    <li class="nav-item">
	                        <a class="d-flex mx-3 py-2 border border-primary bg-light rounded-pill" data-bs-toggle="pill" href="#tab-4">
	                            <span class="text-dark" style="width: 150px;">Base Camp</span>
	                        </a>
	                    </li>
	                </ul>
	                <div class="tab-content">
	                    <!-- Family & Friends -->
	                    <div id="tab-1" class="tab-pane fade show active">
	                    <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	                        <div class="d-flex justify-content-center">
	                            <div class="ticket-pricing text-center">
	                                <h2 class="mb-4">Tickets type & Price</h2>
	                                <table class="table table-bordered">
	                                    <thead>
	                                        <tr>
	                                            <th>Category</th>
	                                            <th>Price</th>
	                                        </tr>
	                                    </thead>
	                                    <tbody>
	                                        <tr>
	                                            <td>Future Kid (0 - 3)</td>
	                                            <td>RM0.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Junior Kid (4 - 12)</td>
	                                            <td>RM103.70</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Big Kid (13 - 60)</td>
	                                            <td>RM156.40</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Super Kid (61 - 100+)</td>
	                                            <td>Free</td>
	                                        </tr>
	                                    </tbody>
	                                </table>
	                                <small class="text-muted">Free if accompanied by paying guest. Photo ID required.</small>
	                            </div>
	                        </div>
	                        </div>
	                    </div>
	                    <!-- School Groups -->
	                    <div id="tab-2" class="tab-pane fade">
	                    <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	                        <div class="d-flex justify-content-center">
	                            <div class="ticket-pricing text-center">
	                                <h2 class="mb-4">Tickets type & Price</h2>
	                                <table class="table table-bordered">
	                                    <thead>
	                                        <tr>
	                                            <th>Category</th>
	                                            <th>Price</th>
	                                        </tr>
	                                    </thead>
	                                    <tbody>
	                                        <tr>
	                                            <td>Junior Kid (4 - 12)<br>Inclusive of chicken rice and water.</td>
	                                            <td>RM58.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Big Kid (13 - 60)</td>
	                                            <td>RM184.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Teacher</td>
	                                            <td>RM0.00</td>
	                                        </tr>
	                                    </tbody>
	                                </table>
	                                <small class="text-muted">1 free teacher pass for every 5 students.</small>
	                            </div>
	                        </div>
	                    </div>
	                    </div>
	                    <!-- Team Building -->
	                    <div id="tab-3" class="tab-pane fade">
	                    <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	                        <div class="d-flex justify-content-center">
	                            <div class="ticket-pricing text-center">
	                                <h2 class="mb-4">Tickets type & Price</h2>
	                                <table class="table table-bordered">
	                                    <thead>
	                                        <tr>
	                                            <th>Category</th>
	                                            <th>Price</th>
	                                        </tr>
	                                    </thead>
	                                    <tbody>
	                                        <tr>
	                                            <td>Junior Kid (4 - 12)</td>
	                                            <td>RM122.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Big Kid (13 - 60)</td>
	                                            <td>RM184.00</td>
	                                        </tr>
	                                    </tbody>
	                                </table>
	                            </div>
	                        </div>
	                    </div>
	                    </div>
	                    <!-- Base Camp -->
	                    <div id="tab-4" class="tab-pane fade">
	                    <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	                        <div class="d-flex justify-content-center">
	                            <div class="ticket-pricing text-center">
	                                <h2 class="mb-4">Tickets type & Price</h2>
	                                <table class="table table-bordered">
	                                    <thead>
	                                        <tr>
	                                            <th>Category</th>
	                                            <th>Price</th>
	                                        </tr>
	                                    </thead>
	                                    <tbody>
	                                        <tr>
	                                            <td>Future Kid (0 - 3)</td>
	                                            <td>RM0.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Junior Kid (4 - 12)</td>
	                                            <td>RM175.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Big Kid (13 - 60)</td>
	                                            <td>RM258.00</td>
	                                        </tr>
	                                        <tr>
	                                            <td>Super Kid (61 - 100+)</td>
	                                            <td>Free</td>
	                                        </tr>
	                                    </tbody>
	                                </table>
	                                <small class="text-muted">Free if accompanied by paying guest. Photo ID required.</small>
	                            </div>
	                        </div>
	                    </div>
	                    <!-- End of Base Camp -->
	                    </div>
	                </div>
	            </div>
	        </div>
	</div>
	<!-- Packages End -->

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
                    <a class="btn btn-link" href="">Packages</a>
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