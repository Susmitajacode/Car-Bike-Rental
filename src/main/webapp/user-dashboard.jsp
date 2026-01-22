<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Session validation using Jakarta
    jakarta.servlet.http.HttpSession sess = request.getSession(false);

    if (sess == null || sess.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp?error=login_required");
        return;
    }

    // You can also show user's email later:
    String userEmail = (String) sess.getAttribute("email");
%>

<!DOCTYPE html>
<html>
<head>
    <title><h1>User Dashboard | Car & Bike Rental</title>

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
        .dash-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 35px;
            box-shadow: 0 2px 10px rgba(120,120,120,0.15);
        }
        h2 {
            font-weight: 600;
            color: #333;
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp" style="color:#0d6efd;">Car & Bike Rental</a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
        </ul>
    </div>
</nav>

<!-- Dashboard Content -->
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">

            <div class="dash-card text-center">

                <h2 class="mb-3">Welcome to Your Dashboard</h2>

                <% if (userEmail != null)
                {
                	%>
                    <p class="text-muted">Logged in as: <strong><%= userEmail %></strong></p>
                   <% 
                }
                %>

                <p class="mb-4">Manage your bookings easily using the options below.</p>

                <!-- Dashboard Buttons -->
                
                
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <a href="view-vehicles" class="btn btn-primary w-100">View Vehicles</a>
                    </div>
                    <div class="col-md-4 mb-3">
                        <a href="book-vehicle.jsp" class="btn btn-outline-primary w-100">Book Vehicle</a>
                    </div>
                    <div class="col-md-4 mb-3">
                        <a href="my-bookings.jsp" class="btn btn-secondary w-100">My Bookings</a>
                    </div>
                </div>

            </div>

        </div>
    </div>
</div>

</body>
</html>
