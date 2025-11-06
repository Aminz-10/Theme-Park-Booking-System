<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="UTF-8" import="java.util.List" %>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="Escape.DatabaseConnection"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setHeader("Expires", "0");

HttpSession sesion = request.getSession(false);
if (session == null || session.getAttribute("userEmail") == null) {
    response.sendRedirect("sign-in.jsp");
    return;
}

String userEmail = (String) session.getAttribute("userEmail");

//Logout the current user
String logoutAction = request.getRequestURI() + "?doLogout=true";
if (request.getQueryString() != null && !request.getQueryString().isEmpty()) {
 logoutAction += "&" + request.getQueryString();
}

if ("true".equals(request.getParameter("doLogout"))) {
 if (session != null) {
   sesion.invalidate(); // Invalidate the session completely
 }

 String logoutGoTo = "sign-in.jsp"; // Change to the JSP file if needed
 if (logoutGoTo != null) {
   response.sendRedirect(logoutGoTo);
   return;
 }
}
%>
<%
int totalUsers = 0;
int totalBookings = 0;
double totalSales = 0.0;
int totalTicketTypes = 0;

Connection connection = null;
PreparedStatement userStatement = null;
PreparedStatement bookingStatement = null;
PreparedStatement salesStatement = null;
PreparedStatement ticketTypesStatement = null;
ResultSet userResultSet = null;
ResultSet bookingResultSet = null;
ResultSet salesResultSet = null;
ResultSet ticketTypesResultSet = null;

try {
    connection = DatabaseConnection.initializeDatabase();

    // Query to get the total number of users
    String userQuery = "SELECT COUNT(*) AS total FROM Users";
    userStatement = connection.prepareStatement(userQuery);
    userResultSet = userStatement.executeQuery();
    if (userResultSet.next()) {
        totalUsers = userResultSet.getInt("total");
    }

    // Query to get the total number of bookings
    String bookingQuery = "SELECT COUNT(*) AS total FROM Bookings";
    bookingStatement = connection.prepareStatement(bookingQuery);
    bookingResultSet = bookingStatement.executeQuery();
    if (bookingResultSet.next()) {
        totalBookings = bookingResultSet.getInt("total");
    }

    // Query to get the total sales
    String salesQuery = "SELECT SUM(total_price) AS total FROM Bookings";
    salesStatement = connection.prepareStatement(salesQuery);
    salesResultSet = salesStatement.executeQuery();
    if (salesResultSet.next()) {
        totalSales = salesResultSet.getDouble("total");
    }

    // Query to get the total number of ticket types
    String ticketTypesQuery = "SELECT COUNT(DISTINCT ticket_type_id) AS total FROM TicketTypes";
    ticketTypesStatement = connection.prepareStatement(ticketTypesQuery);
    ticketTypesResultSet = ticketTypesStatement.executeQuery();
    if (ticketTypesResultSet.next()) {
        totalTicketTypes = ticketTypesResultSet.getInt("total");
    }
} catch (SQLException | ClassNotFoundException e) {
    e.printStackTrace();
} finally {
    try {
        if (userResultSet != null) userResultSet.close();
        if (userStatement != null) userStatement.close();
        if (bookingResultSet != null) bookingResultSet.close();
        if (bookingStatement != null) bookingStatement.close();
        if (salesResultSet != null) salesResultSet.close();
        if (salesStatement != null) salesStatement.close();
        if (ticketTypesResultSet != null) ticketTypesResultSet.close();
        if (ticketTypesStatement != null) ticketTypesStatement.close();
        if (connection != null) connection.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
%>
<%
    // Initialize variables for tables
    Connection connec = null;
    Statement stmt = null;
    ResultSet rs = null;
    List<Map<String, Object>> users = new ArrayList<>();
    List<Map<String, Object>> ticketTypes = new ArrayList<>();
    List<Map<String, Object>> packages = new ArrayList<>();
    List<Map<String, Object>> ticketPrices = new ArrayList<>();
    List<Map<String, Object>> bookings = new ArrayList<>();
    List<Map<String, Object>> bookingDetails = new ArrayList<>();
    List<Map<String, Object>> combinedData = new ArrayList<>();

    try {
    	connec = DatabaseConnection.initializeDatabase();
        stmt = connec.createStatement();

        // Fetch data for Users table
        String userQuery = "SELECT user_id, name, email FROM Users";
        rs = stmt.executeQuery(userQuery);
        while (rs.next()) {
            Map<String, Object> user = new HashMap<>();
            user.put("user_id", rs.getInt("user_id"));
            user.put("name", rs.getString("name"));
            user.put("email", rs.getString("email"));
            users.add(user);
        }
        rs.close();

        // Fetch data for TicketTypes table
        String ticketTypeQuery = "SELECT ticket_type_id, ticket_type_name, description FROM TicketTypes";
        rs = stmt.executeQuery(ticketTypeQuery);
        while (rs.next()) {
            Map<String, Object> ticketType = new HashMap<>();
            ticketType.put("ticket_type_id", rs.getInt("ticket_type_id"));
            ticketType.put("ticket_type_name", rs.getString("ticket_type_name"));
            ticketType.put("description", rs.getString("description"));
            ticketTypes.add(ticketType);
        }
        rs.close();

        // Fetch data for Packages table
        String packageQuery = "SELECT package_id, package_name, min_persons FROM Packages";
        rs = stmt.executeQuery(packageQuery);
        while (rs.next()) {
            Map<String, Object> packageData = new HashMap<>();
            packageData.put("package_id", rs.getInt("package_id"));
            packageData.put("package_name", rs.getString("package_name"));
            packageData.put("min_persons", rs.getInt("min_persons"));
            packages.add(packageData);
        }
        rs.close();

     	// Fetch data for TicketPrices table
        String ticketPriceQuery = "SELECT ticket_price_id, package_id, age_group, price FROM TicketPrices";
        rs = stmt.executeQuery(ticketPriceQuery);
        while (rs.next()) {
            Map<String, Object> ticketPrice = new HashMap<>();
            ticketPrice.put("package_id", rs.getInt("package_id"));
            ticketPrice.put("age_group", rs.getString("age_group"));
            ticketPrice.put("price", rs.getDouble("price"));
            ticketPrice.put("ticket_price_id", rs.getInt("ticket_price_id"));
            ticketPrices.add(ticketPrice);
        }
        rs.close();

        // Fetch data for Bookings table
        String bookingsQuery = "SELECT * FROM Bookings";
        rs = stmt.executeQuery(bookingsQuery);
        while (rs.next()) {
            Map<String, Object> booking = new HashMap<>();
            booking.put("booking_id", rs.getInt("booking_id"));
            booking.put("user_id", rs.getInt("user_id"));
            booking.put("ticket_type_id", rs.getInt("ticket_type_id"));
            booking.put("package_id", rs.getInt("package_id"));
            booking.put("booking_date", rs.getDate("booking_date"));
            booking.put("total_price", rs.getBigDecimal("total_price"));
            bookings.add(booking);
        }
        rs.close();

        // Fetch data for BookingDetails table
        String bookingDetailsQuery = "SELECT * FROM BookingDetails";
        rs = stmt.executeQuery(bookingDetailsQuery);
        while (rs.next()) {
            Map<String, Object> bookingDetail = new HashMap<>();
            bookingDetail.put("booking_detail_id", rs.getInt("booking_detail_id"));
            bookingDetail.put("booking_id", rs.getInt("booking_id"));
            bookingDetail.put("age_group", rs.getString("age_group"));
            bookingDetail.put("quantity", rs.getInt("quantity"));
            bookingDetail.put("price_per_unit", rs.getBigDecimal("price_per_unit"));
            bookingDetails.add(bookingDetail);
        }
        rs.close();
        
     // Fetch data for combined Users, Bookings, BookingDetails, and Packages table
        String query = "SELECT u.user_id, u.name, u.email, b.booking_id, b.ticket_type_id, b.package_id, p.package_name, b.booking_date, b.total_price, "
                     + "bd.booking_detail_id, bd.age_group, bd.quantity, bd.price_per_unit "
                     + "FROM Users u "
                     + "LEFT JOIN Bookings b ON u.user_id = b.user_id "
                     + "LEFT JOIN BookingDetails bd ON b.booking_id = bd.booking_id "
                     + "LEFT JOIN Packages p ON b.package_id = p.package_id";
        rs = stmt.executeQuery(query);

        while (rs.next()) {
            Map<String, Object> data = new HashMap<>();
            data.put("user_id", rs.getInt("user_id"));
            data.put("name", rs.getString("name"));
            data.put("email", rs.getString("email"));
            data.put("booking_id", rs.getInt("booking_id"));
            data.put("ticket_type_id", rs.getInt("ticket_type_id"));
            data.put("package_id", rs.getInt("package_id"));
            data.put("package_name", rs.getString("package_name"));
            data.put("booking_date", rs.getDate("booking_date"));
            data.put("total_price", rs.getDouble("total_price"));
            data.put("booking_detail_id", rs.getInt("booking_detail_id"));
            data.put("age_group", rs.getString("age_group"));
            data.put("quantity", rs.getInt("quantity"));
            data.put("price_per_unit", rs.getDouble("price_per_unit"));
            combinedData.add(data);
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

<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <link rel="apple-touch-icon" sizes="76x76" href="escape_logo.svg">
  <link rel="icon" type="image/png" href="escape_logo.svg">
  <title>
    Escape Admin Dashboard
  </title>
  <!--     Fonts and icons     -->
  <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,400,600,700" rel="stylesheet" />
  <!-- Nucleo Icons -->
  <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
  <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
  <!-- Font Awesome Icons -->
  <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
  <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
  <!-- CSS Files -->
  <link id="pagestyle" href="assets/css/soft-ui-dashboard.css?v=1.0.7" rel="stylesheet" />
  <!-- Nepcha Analytics (nepcha.com) -->
  <!-- Nepcha is a easy-to-use web analytics. No cookies and fully compliant with GDPR, CCPA and PECR. -->
  <script defer data-site="YOUR_DOMAIN_HERE" src="https://api.nepcha.com/js/nepcha-analytics.js"></script>
</head>

<body class="g-sidenav-show  bg-gray-100">
	<aside class="sidenav navbar navbar-vertical navbar-expand-xs border-0 border-radius-xl my-3 fixed-start ms-3 collapse" id="sidenav-main">
    <div class="sidenav-header">
      <i class="fas fa-times p-3 cursor-pointer text-secondary opacity-5 position-absolute end-0 top-0 d-none d-xl-none" aria-hidden="true" id="iconSidenav"></i>
      <a class="navbar-brand m-0" href="#" target="">
        <img src="escape_logo.svg" class="navbar-brand-img h-100" alt="main_logo">
        <span class="ms-1 font-weight-bold">Escape Dashboard</span>
      </a>
    </div>
    <hr class="horizontal dark mt-0">
    <div class="collapse navbar-collapse  w-auto " id="sidenav-collapse-main">
      <ul class="navbar-nav">
        <li class="nav-item">
          <a class="nav-link active" href="">
            <div class="icon icon-shape icon-sm shadow border-radius-md bg-white text-center me-2 d-flex align-items-center justify-content-center">
              <svg width="12px" height="12px" viewBox="0 0 45 40" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
                <title>shop </title>
                <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                  <g transform="translate(-1716.000000, -439.000000)" fill="#FFFFFF" fill-rule="nonzero">
                    <g transform="translate(1716.000000, 291.000000)">
                      <g transform="translate(0.000000, 148.000000)">
                        <path class="color-background opacity-6" d="M46.7199583,10.7414583 L40.8449583,0.949791667 C40.4909749,0.360605034 39.8540131,0 39.1666667,0 L7.83333333,0 C7.1459869,0 6.50902508,0.360605034 6.15504167,0.949791667 L0.280041667,10.7414583 C0.0969176761,11.0460037 -1.23209662e-05,11.3946378 -1.23209662e-05,11.75 C-0.00758042603,16.0663731 3.48367543,19.5725301 7.80004167,19.5833333 L7.81570833,19.5833333 C9.75003686,19.5882688 11.6168794,18.8726691 13.0522917,17.5760417 C16.0171492,20.2556967 20.5292675,20.2556967 23.494125,17.5760417 C26.4604562,20.2616016 30.9794188,20.2616016 33.94575,17.5760417 C36.2421905,19.6477597 39.5441143,20.1708521 42.3684437,18.9103691 C45.1927731,17.649886 47.0084685,14.8428276 47.0000295,11.75 C47.0000295,11.3946378 46.9030823,11.0460037 46.7199583,10.7414583 Z"></path>
                        <path class="color-background" d="M39.198,22.4912623 C37.3776246,22.4928106 35.5817531,22.0149171 33.951625,21.0951667 L33.92225,21.1107282 C31.1430221,22.6838032 27.9255001,22.9318916 24.9844167,21.7998837 C24.4750389,21.605469 23.9777983,21.3722567 23.4960833,21.1018359 L23.4745417,21.1129513 C20.6961809,22.6871153 17.4786145,22.9344611 14.5386667,21.7998837 C14.029926,21.6054643 13.533337,21.3722507 13.0522917,21.1018359 C11.4250962,22.0190609 9.63246555,22.4947009 7.81570833,22.4912623 C7.16510551,22.4842162 6.51607673,22.4173045 5.875,22.2911849 L5.875,44.7220845 C5.875,45.9498589 6.7517757,46.9451667 7.83333333,46.9451667 L19.5833333,46.9451667 L19.5833333,33.6066734 L27.4166667,33.6066734 L27.4166667,46.9451667 L39.1666667,46.9451667 C40.2482243,46.9451667 41.125,45.9498589 41.125,44.7220845 L41.125,22.2822926 C40.4887822,22.4116582 39.8442868,22.4815492 39.198,22.4912623 Z"></path>
                      </g>
                    </g>
                  </g>
                </g>
              </svg>
            </div>
            <span class="nav-link-text ms-1">Dashboard</span>
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="Table.jsp">
            <div class="icon icon-shape icon-sm shadow border-radius-md bg-white text-center me-2 d-flex align-items-center justify-content-center">
              <svg width="12px" height="12px" viewBox="0 0 42 42" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
                <title>office</title>
                <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                  <g transform="translate(-1869.000000, -293.000000)" fill="#FFFFFF" fill-rule="nonzero">
                    <g transform="translate(1716.000000, 291.000000)">
                      <g id="office" transform="translate(153.000000, 2.000000)">
                        <path class="color-background opacity-6" d="M12.25,17.5 L8.75,17.5 L8.75,1.75 C8.75,0.78225 9.53225,0 10.5,0 L31.5,0 C32.46775,0 33.25,0.78225 33.25,1.75 L33.25,12.25 L29.75,12.25 L29.75,3.5 L12.25,3.5 L12.25,17.5 Z"></path>
                        <path class="color-background" d="M40.25,14 L24.5,14 C23.53225,14 22.75,14.78225 22.75,15.75 L22.75,38.5 L19.25,38.5 L19.25,22.75 C19.25,21.78225 18.46775,21 17.5,21 L1.75,21 C0.78225,21 0,21.78225 0,22.75 L0,40.25 C0,41.21775 0.78225,42 1.75,42 L40.25,42 C41.21775,42 42,41.21775 42,40.25 L42,15.75 C42,14.78225 41.21775,14 40.25,14 Z M12.25,36.75 L7,36.75 L7,33.25 L12.25,33.25 L12.25,36.75 Z M12.25,29.75 L7,29.75 L7,26.25 L12.25,26.25 L12.25,29.75 Z M35,36.75 L29.75,36.75 L29.75,33.25 L35,33.25 L35,36.75 Z M35,29.75 L29.75,29.75 L29.75,26.25 L35,26.25 L35,29.75 Z M35,22.75 L29.75,22.75 L29.75,19.25 L35,19.25 L35,22.75 Z"></path>
                      </g>
                    </g>
                  </g>
                </g>
              </svg>
            </div>
            <span class="nav-link-text ms-1">Tables</span>
          </a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="Billing.jsp">
            <div class="icon icon-shape icon-sm shadow border-radius-md bg-white text-center me-2 d-flex align-items-center justify-content-center">
              <svg width="12px" height="12px" viewBox="0 0 43 36" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
                <title>credit-card</title>
                <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                  <g transform="translate(-2169.000000, -745.000000)" fill="#FFFFFF" fill-rule="nonzero">
                    <g transform="translate(1716.000000, 291.000000)">
                      <g transform="translate(453.000000, 454.000000)">
                        <path class="color-background opacity-6" d="M43,10.7482083 L43,3.58333333 C43,1.60354167 41.3964583,0 39.4166667,0 L3.58333333,0 C1.60354167,0 0,1.60354167 0,3.58333333 L0,10.7482083 L43,10.7482083 Z"></path>
                        <path class="color-background" d="M0,16.125 L0,32.25 C0,34.2297917 1.60354167,35.8333333 3.58333333,35.8333333 L39.4166667,35.8333333 C41.3964583,35.8333333 43,34.2297917 43,32.25 L43,16.125 L0,16.125 Z M19.7083333,26.875 L7.16666667,26.875 L7.16666667,23.2916667 L19.7083333,23.2916667 L19.7083333,26.875 Z M35.8333333,26.875 L28.6666667,26.875 L28.6666667,23.2916667 L35.8333333,23.2916667 L35.8333333,26.875 Z"></path>
                      </g>
                    </g>
                  </g>
                </g>
              </svg>
            </div>
            <span class="nav-link-text ms-1">Billing</span>
          </a>
        </li>
        
        
        <li class="nav-item mt-3">
          <h6 class="ps-4 ms-2 text-uppercase text-xs font-weight-bolder opacity-6">Account pages</h6>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="Profile.jsp">
            <div class="icon icon-shape icon-sm shadow border-radius-md bg-white text-center me-2 d-flex align-items-center justify-content-center">
              <svg width="12px" height="12px" viewBox="0 0 46 42" version="1.1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink">
                <title>customer-support</title>
                <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                  <g transform="translate(-1717.000000, -291.000000)" fill="#FFFFFF" fill-rule="nonzero">
                    <g transform="translate(1716.000000, 291.000000)">
                      <g transform="translate(1.000000, 0.000000)">
                        <path class="color-background opacity-6" d="M45,0 L26,0 C25.447,0 25,0.447 25,1 L25,20 C25,20.379 25.214,20.725 25.553,20.895 C25.694,20.965 25.848,21 26,21 C26.212,21 26.424,20.933 26.6,20.8 L34.333,15 L45,15 C45.553,15 46,14.553 46,14 L46,1 C46,0.447 45.553,0 45,0 Z"></path>
                        <path class="color-background" d="M22.883,32.86 C20.761,32.012 17.324,31 13,31 C8.676,31 5.239,32.012 3.116,32.86 C1.224,33.619 0,35.438 0,37.494 L0,41 C0,41.553 0.447,42 1,42 L25,42 C25.553,42 26,41.553 26,41 L26,37.494 C26,35.438 24.776,33.619 22.883,32.86 Z"></path>
                        <path class="color-background" d="M13,28 C17.432,28 21,22.529 21,18 C21,13.589 17.411,10 13,10 C8.589,10 5,13.589 5,18 C5,22.529 8.568,28 13,28 Z"></path>
                      </g>
                    </g>
                  </g>
                </g>
              </svg>
            </div>
            <span class="nav-link-text ms-1">Profile</span>
          </a>
		  </li>
      </ul>
    </div>
    
  </aside>
  <main class="main-content position-relative max-height-vh-100 h-100 border-radius-lg ">
    <!-- Navbar -->
    <nav class="navbar navbar-main navbar-expand-lg px-0 mx-4 shadow-none border-radius-xl" id="navbarBlur" data-scroll="true">
      <div class="container-fluid py-1 px-3">
        <nav aria-label="breadcrumb">
          <ol class="breadcrumb bg-transparent mb-0 pb-0 pt-1 px-0 me-sm-6 me-5">
            <li class="breadcrumb-item text-sm"><a class="opacity-5 text-dark" href="javascript:;">Pages</a></li>
            <li class="breadcrumb-item text-sm text-dark active" aria-current="page">Dashboard</li>
          </ol>
          <h6 class="font-weight-bolder mb-0">Dashboard</h6>
        </nav>
        <div class="collapse navbar-collapse mt-sm-0 mt-2 me-md-0 me-sm-4" id="navbar">
          <div class="ms-md-auto pe-md-3 d-flex align-items-center">
            
          </div>
          
          <ul class="navbar-nav  justify-content-end">
            <li class="nav-item px-3 d-flex align-items-center">
            <a href="javascript:;" class="nav-link text-body p-0" id="iconNavbarSidenav">
              <div class="sidenav-toggler-inner">
                  <i class="sidenav-toggler-line"></i>
                  <i class="sidenav-toggler-line"></i>
                  <i class="sidenav-toggler-line"></i>
               </div>
             </a>
            </li>
            <li class="nav-item d-flex align-items-center">
             <a href="<%= logoutAction %>" class="nav-link text-body font-weight-bold px-0">
                <i class="fa fa-user me-sm-1"></i>
                <span class="d-sm-inline d-none">Logout</span>
              </a>
            </li>
            
           </ul>
            </li>
          </ul>
        </div>
      </div>
    </nav>
    <!-- End Navbar -->
    
    <div class="container-fluid py-4">
      <div class="row">
      
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
		    <div class="card">
		        <div class="card-body p-3">
		            <div class="row">
		                <div class="col-8">
		                    <div class="numbers">
		                        <p class="text-sm mb-0 text-capitalize font-weight-bold">Total Ticket Types</p>
		                        <h5 class="font-weight-bolder mb-0">
		                            <%= totalTicketTypes %>
		                        </h5>
		                    </div>
		                </div>
		                <div class="col-4 text-end">
		                    <div class="icon icon-shape bg-gradient-primary shadow text-center border-radius-md">
		                        <i class="ni ni-tag text-lg opacity-10" aria-hidden="true"></i>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
        
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
		    <div class="card">
		        <div class="card-body p-3">
		            <div class="row">
		                <div class="col-8">
		                    <div class="numbers">
		                        <p class="text-sm mb-0 text-capitalize font-weight-bold">Total Customer</p>
		                        <h5 class="font-weight-bolder mb-0">
		                            <%= totalUsers %>
		                        </h5>
		                    </div>
		                </div>
		                <div class="col-4 text-end">
		                    <div class="icon icon-shape bg-gradient-primary shadow text-center border-radius-md">
		                        <i class="ni ni-world text-lg opacity-10" aria-hidden="true"></i>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
		
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
		    <div class="card">
		        <div class="card-body p-3">
		            <div class="row">
		                <div class="col-8">
		                    <div class="numbers">
		                        <p class="text-sm mb-0 text-capitalize font-weight-bold">Total Bookings</p>
		                        <h5 class="font-weight-bolder mb-0">
		                            <%= totalBookings %>
		                        </h5>
		                    </div>
		                </div>
		                <div class="col-4 text-end">
		                    <div class="icon icon-shape bg-gradient-primary shadow text-center border-radius-md">
		                        <i class="ni ni-paper-diploma text-lg opacity-10" aria-hidden="true"></i>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
        
        <div class="col-xl-3 col-sm-6 mb-xl-0 mb-4">
		    <div class="card">
		        <div class="card-body p-3">
		            <div class="row">
		                <div class="col-8">
		                    <div class="numbers">
		                        <p class="text-sm mb-0 text-capitalize font-weight-bold">Total Sales</p>
		                        <h5 class="font-weight-bolder mb-0">
		                            RM <%= String.format("%.2f", totalSales) %>
		                        </h5>
		                    </div>
		                </div>
		                <div class="col-4 text-end">
		                    <div class="icon icon-shape bg-gradient-primary shadow text-center border-radius-md">
		                        <i class="ni ni-money-coins text-lg opacity-10" aria-hidden="true"></i>
		                    </div>
		                </div>
		            </div>
		        </div>
		    </div>
		</div>
		
      </div>
      <div class="row mt-4">
        <div class="col-lg-7 mb-lg-0 mb-4">
          <div class="card">
            
          </div>
        </div>
        
      </div>
      <div class="row mt-4">
        <div class="col-lg-5 mb-lg-0 mb-4">
          <div class="card z-index-2">
            <div class="card-body p-3">
              <div class=" border-radius-lg pe-1 mb-3">
                  <img style="border-radius: 5%;" src="img/admin.png" width="100%">
              </div>
              <h6 class="ms-2 mt-4 mb-0"> Active Users </h6>
              <p class="text-sm ms-2"> <span class="font-weight-bolder">Good Job!</span></p>
              
            </div>
          </div>
        </div>
        
        <div class="col-lg-7">
        <div class="card z-index-2">
            <div class="card-header pb-0">
                <h6>Sales overview</h6>
                <p class="text-sm">
                    <span class="font-weight-bold">Each week</span>
                </p>
            </div>
            <div class="card-body p-3">
                <div class="chart">
                    <canvas id="chart-line" class="chart-canvas" height="300"></canvas>
                </div>
            </div>
        </div>
    </div>
        
      </div>
      <div class="row my-4">
      
      
      <div class="col-lg-8 col-md-6 mb-md-0 mb-4">
    <div class="card">
        <div class="card-header pb-0">
        <div class="table-container" style="padding: 1rem;">
            <div class="row">
                <div class="col-lg-6 col-7">
                    <h6>Booking Report</h6>
                </div>
                <div class="col-lg-6 col-5 my-auto text-end">
                    <input type="text" id="searchEmail" placeholder="Search by email" class="form-control">
                </div>
            </div>
        </div>
        <div class="card-body px-0 pb-2">
            <div class="table-responsive">
                <table class="table align-items-center mb-0" id="combinedTable">
                   <thead>
                        <tr>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">User ID</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Name</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Email</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Booking ID</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Package</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Booking Date</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Total Price</th>
                            <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            Integer prevUserId = null;
                            Integer prevPackageId = null;
                            Integer prevBookingId = null;
                            for (Map<String, Object> data : combinedData) {
                                Integer userId = (Integer) data.get("user_id");
                                Integer packageId = (Integer) data.get("package_id");
                                Integer bookingId = (Integer) data.get("booking_id");

                                boolean newUser = !userId.equals(prevUserId);
                                boolean newPackage = !packageId.equals(prevPackageId);
                                boolean newBooking = !bookingId.equals(prevBookingId);

                                if (newUser || newPackage || newBooking) {
                        %>
                        <tr>
                            <td><p class="text-sm font-weight-bold mb-0 align-middle text-center"><%= data.get("user_id") %></p></td>
                            <td><h6 class="text-sm font-weight-bold mb-0"><%= data.get("name") %></h6></td>
                            <td><p class="text-sm font-weight-bold mb-0"><%= data.get("email") %></p></td>
                            <td><p class="text-sm font-weight-bold mb-0 align-middle text-center"><%= data.get("booking_id") %></p></td>
                            <td><p class="text-sm font-weight-bold mb-0"><%= data.get("package_name") %></p></td>
                            <td><p class="text-sm font-weight-bold mb-0 align-middle text-center"><%= data.get("booking_date") %></p></td>
                            <td><p class="text-sm font-weight-bold mb-0">RM <%= data.get("total_price") %></p></td>
                            <td class="align-middle text-center"><button class="btn bg-gradient-dark mb-0" onclick="openReceipt(<%= data.get("booking_id") %>)">Generate Receipt</button></td>
                        </tr>
                        <% 
                                }
                                prevUserId = userId;
                                prevPackageId = packageId;
                                prevBookingId = bookingId;
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
        </div>
    </div>
</div>

<script>
    document.getElementById('searchEmail').addEventListener('keyup', function() {
        var filter = this.value.toLowerCase();
        var rows = document.querySelectorAll('#combinedTable tbody tr');

        rows.forEach(row => {
            var email = row.cells[2].textContent.toLowerCase();
            if (email.includes(filter)) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    });

    function openReceipt(bookingId) {
        var url = 'generateReceipt.jsp?booking_id=' + bookingId;
        var width = 800;
        var height = 600;
        var left = (screen.width / 2) - (width / 2);
        var top = (screen.height / 2) - (height / 2);
        window.open(url, 'Receipt', 'toolbar=no, location=no, directories=no, status=no, menubar=no, scrollbars=yes, resizable=no, copyhistory=no, width=' + width + ', height=' + height + ', top=' + top + ', left=' + left);
    }
</script>

        <div class="col-lg-4 col-md-6">
        <div class="card h-100">
            <div class="card-header pb-0">
                <h6>Escape booking overview</h6>
                <p class="text-sm">
                    <span class="font-weight-bold">All booking list</span>
                </p>
            </div>
            <div class="card-body p-3">
                <div class="timeline timeline-one-side">
                    <%
                        Connection conn = null;
                        PreparedStatement stat = null;
                        ResultSet result = null;
                        try {
                            conn = DatabaseConnection.initializeDatabase();
                            String sql = "SELECT booking_id, booking_date FROM Bookings ORDER BY booking_date DESC";
                            stat = conn.prepareStatement(sql);
                            result = stat.executeQuery();

                            while (result.next()) {
                                int bookingId = result.getInt("booking_id");
                                String bookingDate = result.getString("booking_date");
                    %>
                    <div class="timeline-block">
                        <span class="timeline-step">
                            <i class="ni ni-money-coins text-dark text-gradient"></i>
                        </span>
                        <div class="timeline-content">
                            <h6 class="text-dark text-sm font-weight-bold mb-0">Booking #<%= bookingId %></h6>
                            <p class="text-secondary font-weight-bold text-xs mt-1 mb-0"><%= bookingDate %></p>
                        </div>
                    </div>
                    <%
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        } finally {
                            if (result != null) try { result.close(); } catch (SQLException e) { e.printStackTrace(); }
                            if (stat != null) try { stat.close(); } catch (SQLException e) { e.printStackTrace(); }
                            if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
                        }
                    %>
                </div>
            </div>
        </div>
    </div>
        
      </div>
      
      <footer class="footer pt-3  ">
        <div class="container-fluid">
          <div class="row align-items-center justify-content-lg-between">
            <div class="col-lg-6 mb-lg-0 mb-4">
              <div class="copyright text-center text-sm text-muted text-lg-start">
                © <script>
                  document.write(new Date().getFullYear())
                </script>, made by
                <a href="#" class="font-weight-bold" target="">Escape Theme Park</a>
              </div>
            </div>
            
          </div>
        </div>
      </footer>
    </div>
  </main>
  <div class="fixed-plugin">
    <a class="fixed-plugin-button text-dark position-fixed px-3 py-2">
      <i class="fa fa-cog py-2"> </i>
    </a>
    <div class="card shadow-lg ">
      <div class="card-header pb-0 pt-3 ">
        <div class="float-start">
          <h5 class="mt-3 mb-0">Dashboard Configurator</h5>
          <p>Escape Theme Park</p>
        </div>
        <div class="float-end mt-4">
          <button class="btn btn-link text-dark p-0 fixed-plugin-close-button">
            <i class="fa fa-close"></i>
          </button>
        </div>
        <!-- End Toggle Button -->
      </div>
      <hr class="horizontal dark my-1">
      <div class="card-body pt-sm-3 pt-0">
        <!-- Sidebar Backgrounds -->
        <div>
          <h6 class="mb-0">Sidebar Colors</h6>
        </div>
        <a href="javascript:void(0)" class="switch-trigger background-color">
          <div class="badge-colors my-2 text-start">
            <span class="badge filter bg-gradient-primary active" data-color="primary" onClick="sidebarColor(this)"></span>
            <span class="badge filter bg-gradient-dark" data-color="dark" onClick="sidebarColor(this)"></span>
            <span class="badge filter bg-gradient-info" data-color="info" onClick="sidebarColor(this)"></span>
            <span class="badge filter bg-gradient-success" data-color="success" onClick="sidebarColor(this)"></span>
            <span class="badge filter bg-gradient-warning" data-color="warning" onClick="sidebarColor(this)"></span>
            <span class="badge filter bg-gradient-danger" data-color="danger" onClick="sidebarColor(this)"></span>
          </div>
        </a>
        <!-- Sidenav Type -->
        <div class="mt-3">
          <h6 class="mb-0">Sidenav Type</h6>
          <p class="text-sm">Choose between 2 different sidenav types.</p>
        </div>
        <div class="d-flex">
          <button class="btn bg-gradient-primary w-100 px-3 mb-2 active" data-class="bg-transparent" onClick="sidebarType(this)">Transparent</button>
          <button class="btn bg-gradient-primary w-100 px-3 mb-2 ms-2" data-class="bg-white" onClick="sidebarType(this)">White</button>
        </div>
        <p class="text-sm d-xl-none d-block mt-2">You can change the sidenav type just on desktop view.</p>
        <!-- Navbar Fixed -->
        <div class="mt-3">
          <h6 class="mb-0">Navbar Fixed</h6>
        </div>
        <div class="form-check form-switch ps-0">
          <input class="form-check-input mt-1 ms-auto" type="checkbox" id="navbarFixed" onClick="navbarFixed(this)">
        </div>
      </div>
    </div>
  </div>
  <!--   Core JS Files   -->
  <script src="assets/js/core/popper.min.js"></script>
  <script src="assets/js/core/bootstrap.min.js"></script>
  <script src="assets/js/plugins/perfect-scrollbar.min.js"></script>
  <script src="assets/js/plugins/smooth-scrollbar.min.js"></script>
  <script src="assets/js/plugins/chartjs.min.js"></script>
  <script>
        <% 
            List<Integer> weeks = new ArrayList<>();
            List<Double> totSales = new ArrayList<>();

            try {
                Connection con = DatabaseConnection.initializeDatabase();
                String sql = "SELECT WEEK(booking_date) AS week, SUM(total_price) AS total_sales FROM Bookings GROUP BY WEEK(booking_date) ORDER BY week";
                PreparedStatement statement = con.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery();

                while (resultSet.next()) {
                    weeks.add(resultSet.getInt("week"));
                    totSales.add(resultSet.getDouble("total_sales"));
                }

                resultSet.close();
                statement.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
        var ctx2 = document.getElementById("chart-line").getContext("2d");

        new Chart(ctx2, {
            type: "line",
            data: {
                labels: <%= weeks %>,
                datasets: [{
                    label: "Total Sales",
                    tension: 0.4,
                    borderWidth: 0,
                    pointRadius: 0,
                    borderColor: "#cb0c9f",
                    borderWidth: 3,
                    backgroundColor: "rgba(203,12,159,0.2)",
                    fill: true,
                    data: <%= totSales %>,
                    maxBarThickness: 6
                }],
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false,
                    }
                },
                interaction: {
                    intersect: false,
                    mode: 'index',
                },
                scales: {
                    y: {
                        grid: {
                            drawBorder: false,
                            display: true,
                            drawOnChartArea: true,
                            drawTicks: false,
                            borderDash: [5, 5]
                        },
                        ticks: {
                            display: true,
                            padding: 10,
                            color: '#b2b9bf',
                            font: {
                                size: 11,
                                family: "Open Sans",
                                style: 'normal',
                                lineHeight: 2
                            },
                        }
                    },
                    x: {
                        grid: {
                            drawBorder: false,
                            display: false,
                            drawOnChartArea: false,
                            drawTicks: false,
                            borderDash: [5, 5]
                        },
                        ticks: {
                            display: true,
                            color: '#b2b9bf',
                            padding: 20,
                            font: {
                                size: 11,
                                family: "Open Sans",
                                style: 'normal',
                                lineHeight: 2
                            },
                        }
                    },
                },
            },
        });
    </script>
  <script>
    var win = navigator.platform.indexOf('Win') > -1;
    if (win && document.querySelector('#sidenav-scrollbar')) {
      var options = {
        damping: '0.5'
      }
      Scrollbar.init(document.querySelector('#sidenav-scrollbar'), options);
    }
  </script>
  <script src="assets/js/soft-ui-dashboard.min.js?v=1.0.7"></script>
</body>
</html>