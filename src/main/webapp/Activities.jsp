<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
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
                <h1 class="text-primary m-0"><img src="img/escape_logo.svg" alt="Escape">	Escape</h1>
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="fa fa-bars"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <div class="navbar-nav ms-auto py-0">
                    <a href="index.jsp" class="nav-item nav-link">Home</a>
					<a href="Packages.jsp" class="nav-item nav-link">Packages</a>
					<a href="#" class="nav-item nav-link active">Activities</a>
                    <a href="Contact.jsp" class="nav-item nav-link">Contact</a>
                </div>
                <a href="BuyTicket.jsp" class="btn btn-primary rounded-pill py-2 px-4">Buy Tickets</a>
            </div>
        </nav>

        <div class="container-fluid bg-primary py-5 mb-5 hero-header">
            <div class="container py-5">
                <div class="row justify-content-center py-5">
                    <div class="col-lg-10 pt-lg-5 mt-lg-5 text-center">
                        <h1 class="display-3 text-white animated slideInDown">Activities</h1>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb justify-content-center">
                                <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                                <li class="breadcrumb-item text-white active" aria-current="page">Activities</li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Navbar & Hero End -->


    <!-- Activities Start -->
    <div class="container-xxl py-5">
        <div class="container">
            <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
                <h6 class="section-title bg-white text-center text-primary px-3">Activities</h6>
                <h1 class="mb-4">Explore Activities</h1>
                <p class="mb-4">Lets join our activities for more fun.</p><br>
            </div>
        <div class="tab-class text-center">
            <div class="tab-content">
                <div id="ActivitiesTab-1" class="tab-pane fade show p-0 active">
                    <div class="row g-4 wow fadeInDown" data-wow-delay="0.2s">
                        <!-- AK Academy -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/academy.jpeg" class="img-fluid w-50 rounded" alt="AK Academy">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">AK Academy</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- AK Splash -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/splash.jpg" class="img-fluid w-50 rounded" alt="AK Splash">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">AK Splash</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Aerobat -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/aerobat.jpeg" class="img-fluid w-50 rounded" alt="Aerobat">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Aerobat</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/jump.jpeg" class="img-fluid w-50 rounded" alt="Atan's Jump">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Atan's Jump</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/lemur.jpeg" class="img-fluid w-50 rounded" alt="Flying Lemur">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Flying Lemur</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/leap.jpg" class="img-fluid w-50 rounded" alt="Atan's Leap">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Atan's Leap</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/flip.jpg" class="img-fluid w-50 rounded" alt="Banana Fli">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Banana Flip</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/tail.jpg" class="img-fluid w-50 rounded" alt="Family Trail">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Family Trail</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Atan's Jump -->
                        <div class="col-md-6 col-lg-4">
                            <div class="activity-item">
                                <img src="img/twister.jpeg" class="img-fluid w-50 rounded" alt="Family Twister">
                                <div class="text-center p-4">
                                    <h5 class="text-dark text-uppercase mb-2">Family Twister</h5>
                                    <a href="#" class="btn-hover text-primary">More Info <i class="fa fa-arrow-right ms-2"></i></a>
                                </div>
                            </div>
                        </div>
                        <!-- Add the rest of the activities in similar blocks -->
                        <!-- You can add more activity blocks here following the same structure -->
                    </div>
                </div>
            </div>
        </div>
        </div>
    </div>
    <!-- Activities End -->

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
                    <a class="btn btn-link" href="#">Activities</a>
                    <a class="btn btn-link" href="Contact.jsp">Contact Us</a>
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