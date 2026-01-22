<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Car & Bike Rental System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f7f9fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .navbar-custom {
            background-color: #ffffff;
            border-bottom: 1px solid #e2e2e2;
        }
        .navbar-custom .nav-link {
            color: #333;
            font-weight: 500;
        }
        .navbar-custom .nav-link:hover {
            color: #0d6efd;
        }
        .hero-section {
            margin-top: 80px;
        }
        .hero-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 2px 10px rgba(120, 120, 120, 0.12);
        }
        h1 {
            font-size: 2.2rem;
            font-weight: 600;
            color: #333;
        }
        p {
            font-size: 1.1rem;
            color: #555;
        }
        .btn-custom {
            padding: 10px 25px;
            font-size: 1rem;
            border-radius: 6px;
        }
    </style>

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm fixed-top">
    <div class="container">        
                                  <!--  //acting as a placeholder link -->     
        <a class="navbar-brand fw-bold" href="#" style="color:#0d6efd;">Car & Bike Rental</a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="register.jsp">Register</a></li>
            <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
            <li class="nav-item"><a class="nav-link" href="user-dashboard.jsp">Dashboard</a></li>
        </ul>
    </div>
</nav>

<!-- Main Content -->
<div class="container hero-section">
    <div class="row justify-content-center">
        <div class="col-md-7">

            <div class="hero-card text-center">
                <h1>Welcome to Car & Bike Rental System</h1>
                <p>Your gateway to booking cars and bikes easily and quickly.</p>

                <a href="register.jsp" class="btn btn-primary btn-custom mt-2">Get Started</a>
                <a href="login.jsp" class="btn btn-outline-primary btn-custom mt-2">Login</a>
            </div>

        </div>
    </div>
</div>

</body>
</html>
