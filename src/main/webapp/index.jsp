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
                    <a href="#" class="nav-item nav-link active">Home</a>
					<a href="Packages.jsp" class="nav-item nav-link">Packages</a>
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
                        <h1 class="display-3 text-white mb-3 animated slideInDown">Time to Play</h1>
                        <p class="fs-4 text-white mb-4 animated slideInDown">ESCAPE is the fun destination with exciting rides and games hosted in a natural environment.</p>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Navbar & Hero End -->


    <!-- About Start -->
    <div class="container-xxl py-5">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.1s" style="min-height: 400px;">
                    <div class="position-relative h-100">
                        <img class="img-fluid position-absolute w-100 h-100" src="img/bg1.jpg" alt="" style="object-fit: cover;">
                    </div>
                </div>
                <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.3s">
                    <h6 class="section-title bg-white text-start text-primary pe-3">About Us</h6>
                    <h1 class="mb-4">Welcome to <span class="text-primary">Escape Theme Park</span></h1>
                    <p class="mb-4">ESCAPE is the fun destination with exciting rides and games hosted in a natural environment</p>
                    <p class="mb-4">ESCAPE re-introduces the play and values of yesteryear so to inject reality into a world overdependent on an isolation-inducing electronic lifestyle. Through fun activities, with an emphasis on self-directed and self-powered play, the visitor experiences Low Tech, High Fun.</p>
                    <p class="mb-4">ESCAPE demonstrates there's no age limit to having fun as the rides and games are designed for a wide range of age groups, abilities, and energy levels.</p>
                    <a class="btn btn-primary py-3 px-5 mt-2" href="">Read More</a>
                </div>
            </div>
        </div>
    </div>
    <!-- About End -->


    <!-- Services Start -->
	<div class="container-xxl py-5">
	    <div class="container">
	        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
	            <h6 class="section-title bg-white text-center text-primary px-3">Services</h6>
	            <h1 class="mb-5">ESCAPE Theme Park</h1>
	        </div>
	        <div class="row g-4">
	            <div class="col-lg-3 col-sm-6 wow fadeInUp" data-wow-delay="0.1s">
	                <div class="service-item rounded pt-3">
	                    <div class="p-4">
	                        <i class="fa fa-universal-access fa-3x text-primary mb-4"></i>
	                        <h5>Adventurous Rides</h5>
	                        <p>Experience the thrill of our exhilarating rides that cater to all ages and adventure levels.</p>
	                    </div>
	                </div>
	            </div>
	            <div class="col-lg-3 col-sm-6 wow fadeInUp" data-wow-delay="0.3s">
	                <div class="service-item rounded pt-3">
	                    <div class="p-4">
	                        <i class="fa fa-users fa-3x text-primary mb-4"></i>
	                        <h5>Family-Friendly Attractions</h5>
	                        <p>Enjoy a variety of attractions that are perfect for family outings and create lasting memories together.</p>
	                    </div>
	                </div>
	            </div>
	            <div class="col-lg-3 col-sm-6 wow fadeInUp" data-wow-delay="0.5s">
	                <div class="service-item rounded pt-3">
	                    <div class="p-4">
	                        <i class="fa fa-leaf fa-3x text-primary mb-4"></i>
	                        <h5>Nature Exploration</h5>
	                        <p>Explore the beauty of nature with our eco-friendly activities that promote outdoor play and adventure.</p>
	                    </div>
	                </div>
	            </div>
	            <div class="col-lg-3 col-sm-6 wow fadeInUp" data-wow-delay="0.7s">
	                <div class="service-item rounded pt-3">
	                    <div class="p-4">
	                        <i class="fa fa-calendar fa-3x text-primary mb-4"></i>
	                        <h5>Special Events</h5>
	                        <p>Join us for special events and seasonal activities that make every visit unique and exciting.</p>
	                    </div>
	                </div>
	            </div>
	        </div>
	    </div>
	</div>
	<!-- Services End -->



    <!-- Destination Start -->
    <div class="container-xxl py-5 destination">
        <div class="container">
            <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
                <h6 class="section-title bg-white text-center text-primary px-3">Price</h6>
                <h1 class="mb-5">Ticket Prices</h1>
            </div>
            <div class="row g-3">
                
                <div class="col-lg-5 col-md-6 wow zoomIn price" data-wow-delay="0.7s" width=100%>
                    <a class="position-relative d-block h-100 overflow-hidden">
                        <img class="img-fluid w-100 h-100" src="img/price.png" alt="">
                        <div class="bg-white text-danger fw-bold top-0 start-0 m-3 py-1 px-2"></div>
                        <div class="bg-white text-primary fw-bold bottom-0 end-0 m-3 py-1 px-2"></div>
                    </a>
                </div>
            </div>
        </div>
    </div>
    <!-- Destination Start -->


    <!-- Package Start -->
    <div class="bg-light">
    <div class="container-xxl py-5">
        <div class="container">
            <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
                <h6 class="section-title bg-light text-center text-primary px-3">About</h6>
                <h1 class="mb-5">More about ESCAPE</h1>
            </div>
            <div class="row g-4 justify-content-center">
                <div class="col-lg-4 col-md-6 size wow fadeInUp" data-wow-delay="0.1s">
                    <div class="package-item">
                        <div class="overflow-hidden">
                            <img class="img-fluid" src="img/activities.jpg" alt="">
                        </div>
                        <div class="text-center p-4">
                            <h3 class="mb-0">Activities</h3>
                            <p>Over 35 rides and attractions for all age groups and physical abilities.</p>
                            <div class="d-flex justify-content-center mb-2">
                                <a href="#" class="btn btn-sm btn-primary px-3 border-end" style="border-radius: 30px 30px 30px 30px;">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 size wow fadeInUp" data-wow-delay="0.3s">
                    <div class="package-item">
                        <div class="overflow-hidden">
                            <img class="img-fluid" src="img/general.jpg" alt="">
                        </div>
                        
                        <div class="text-center p-4">
                            <h3 class="mb-0">General Info</h3>
                            <p>Everything you need to know before your visit to ESCAPE Penang.</p>
                            <div class="d-flex justify-content-center mb-2">
                                <a href="#" class="btn btn-sm btn-primary px-3 border-end" style="border-radius: 30px 30px 30px 30px;">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
				<div class="col-lg-4 col-md-6 size wow fadeInUp" data-wow-delay="0.3s">
                    <div class="package-item">
                        <div class="overflow-hidden">
                            <img class="img-fluid" src="img/base.jpg" alt="">
                        </div>
                        
                        <div class="text-center p-4">
                            <h3 class="mb-0">Base Camp</h3>
                            <p>Extend your playtime with BASE CAMP 2D1N at ESCAPE.</p>
                            <div class="d-flex justify-content-center mb-2">
                                <a href="#" class="btn btn-sm btn-primary px-3 border-end" style="border-radius: 30px 30px 30px 30px;">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
				
				<div class="col-lg-4 col-md-6 size wow fadeInUp" data-wow-delay="0.5s">
                    <div class="package-item">
                        <div class="overflow-hidden">
                            <img class="img-fluid" src="img/team.jpg" alt="">
                        </div>
                        
                        <div class="text-center p-4">
                            <h3 class="mb-0">Team Building</h3>
                            <p>100% HRDF-Claimable. No. 1 team building venue in Malaysia.</p>
                            <div class="d-flex justify-content-center mb-2">
                                <a href="#" class="btn btn-sm btn-primary px-3" style="border-radius: 30px 30px 30px 30px;">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
				
                <div class="col-lg-4 col-md-6 size wow fadeInUp" data-wow-delay="0.5s">
                    <div class="package-item">
                        <div class="overflow-hidden">
                            <img class="img-fluid" src="img/school.jpg" alt="">
                        </div>
                        
                        <div class="text-center p-4">
                            <h3 class="mb-0">School Trip</h3>
                            <p>For Kindergarten, Primary and Secondary Schools</p>
                            <div class="d-flex justify-content-center mb-2">
                                <a href="#" class="btn btn-sm btn-primary px-3" style="border-radius: 30px 30px 30px 30px;">Read More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </div>
    <!-- Package End -->
    
    <!-- Map Start -->
    <div class="container-xxl py-5 destination">
        <div class="container">
            <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
                <h6 class="section-title bg-white text-center text-primary px-3">Map</h6>
                <h1 class="mb-5">Theme Park Map</h1>
            </div>
            <div class="row g-3">
                
                <div class="col-lg-5 col-md-6 wow zoomIn price" data-wow-delay="0.7s" width=100%>
                    <a class="position-relative d-block h-100 overflow-hidden">
                        <img class="img-fluid w-100 h-100" src="img/map.jpg" alt="">
                        <div class="bg-white text-danger fw-bold top-0 start-0 m-3 py-1 px-2"></div>
                        <div class="bg-white text-primary fw-bold bottom-0 end-0 m-3 py-1 px-2"></div>
                    </a>
                </div>
            </div>
        </div>
    </div>
    <!-- Map Start -->
						
    <!-- Process Start -->
    <div class="container-xxl py-5">
        <div class="container">
            <div class="text-center pb-4 wow fadeInUp" data-wow-delay="0.1s">
                <h6 class="section-title bg-white text-center text-primary px-3">Process</h6>
                <h1 class="mb-5">3 Easy Steps</h1>
            </div>
            <div class="row gy-5 gx-4 justify-content-center">
                <div class="col-lg-4 col-sm-6 text-center pt-4 wow fadeInUp" data-wow-delay="0.1s">
                    <div class="position-relative border border-primary pt-5 pb-4 px-4">
                        <div class="d-inline-flex align-items-center justify-content-center bg-primary rounded-circle position-absolute top-0 start-50 translate-middle shadow" style="width: 100px; height: 100px;">
                            <i class="fa fa-globe fa-3x text-white animated-icon"></i>
                        </div>
                        <h5 class="mt-4">Choose A Ticket Type</h5>
                        <hr class="w-25 mx-auto bg-primary mb-1">
                        <hr class="w-50 mx-auto bg-primary mt-0">
                        <p class="mb-0">Select your preferred ticket type to enjoy a day of fun-filled adventures at the waterpark!
						<br>Refer the ticket prices</p>
                    </div>
                </div>
                <div class="col-lg-4 col-sm-6 text-center pt-4 wow fadeInUp" data-wow-delay="0.3s">
                    <div class="position-relative border border-primary pt-5 pb-4 px-4">
                        <div class="d-inline-flex align-items-center justify-content-center bg-primary rounded-circle position-absolute top-0 start-50 translate-middle shadow" style="width: 100px; height: 100px;">
                            <i class="fa fa-dollar-sign fa-3x text-white animated-icon"></i>
                        </div>
                        <h5 class="mt-4">Pay Online</h5>
                        <hr class="w-25 mx-auto bg-primary mb-1">
                        <hr class="w-50 mx-auto bg-primary mt-0">
                        <p class="mb-0">Securely pay for your waterpark tickets online, hassle-free, and get ready for a splashing good time!
						</p>
                    </div>
                </div>
                <div class="col-lg-4 col-sm-6 text-center pt-4 wow fadeInUp" data-wow-delay="0.5s">
                    <div class="position-relative border border-primary pt-5 pb-4 px-4">
                        <div class="d-inline-flex align-items-center justify-content-center bg-primary rounded-circle position-absolute top-0 start-50 translate-middle shadow" style="width: 100px; height: 100px;">
                            <i class="fa fa-bath fa-3x text-white animated-icon"></i>
                        </div>
                        <h5 class="mt-4">Enjoy Escape Today</h5>
                        <hr class="w-25 mx-auto bg-primary mb-1">
                        <hr class="w-50 mx-auto bg-primary mt-0">
                        <p class="mb-0">Dive into excitement as you soak up the sun, splash through thrilling rides, and create unforgettable memories at the waterpark!</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Process Start -->


    


    <!-- Testimonial Start -->
    <div class="container-xxl py-5 wow fadeInUp" data-wow-delay="0.1s">
        <div class="container">
            <div class="text-center">
                <h6 class="section-title bg-white text-center text-primary px-3">Feedbacks</h6>
                <h1 class="mb-5">Our Clients Say!!!</h1>
            </div>
            <div class="owl-carousel testimonial-carousel position-relative">
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team5.png" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Irwan Nia</h5>
                    <p>Semanggol, Singapore</p>
                    <p class="mb-0">Memang seronok gila!</p>
                </div>
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team1.png" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Leonardo DiCaprio</h5>
                    <p>Tapah, Selangor</p>
                    <p class="mt-2 mb-0">Memang sesuai bawak family.</p>
                </div>
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team6.png" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Mirgedo</h5>
                    <p>Kuala Lumpur, Pahang</p>
                    <p class="mt-2 mb-0">Not bad, Layanan memang sangat bagus.</p>
                </div>
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team3.png" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Lim Han Ching</h5>
                    <p>Teluk Intan, Kelantan</p>
                    <p class="mt-2 mb-0">Memang seronok woi!</p>
                </div>
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team4.png" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Hang Jebak</h5>
                    <p>Cyberjaya, Kedah</p>
                    <p class="mt-2 mb-0">Hangpa semua memang terbaik!</p>
                </div>
                <div class="testimonial-item bg-white text-center border p-4">
                    <img class="bg-white rounded-circle shadow p-1 mx-auto mb-3" src="img/team7.jpg" style="width: 80px; height: 80px;">
                    <h5 class="mb-0">Mirud</h5>
                    <p>Cameron Highlands, Johor</p>
                    <p class="mt-2 mb-0">Harga berpatutan dengan packages.</p>
                </div>
            </div>
        </div>
    </div>
    <!-- Testimonial End -->
        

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
                            <a href="#">Home</a>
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