<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register | Car & Bike Rental</title>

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
        .form-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 35px;
            box-shadow: 0 2px 10px rgba(120,120,120,0.15);
        }
        h3 {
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
            <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
        </ul>
    </div>
</nav>

<!-- Main Content -->
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">

            <div class="form-card">

                <h3 class="text-center mb-4">Create an Account</h3>

                <!-- Success message -->
                <% if(request.getParameter("msg") != null) { %>
                    <div class="alert alert-success text-center">
                        Registration successful! Please login.
                    </div>
                <% } %>

                <!-- Error message -->
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert alert-danger text-center">
                        Registration failed. Try again.
                    </div>
                <% } %>

                <form action="register" method="post">

                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>

                    <button class="btn btn-primary w-100">Register</button>

                    <p class="mt-3 text-center">
                        Already have an account? 
                        <a href="login.jsp">Login</a>
                    </p>

                </form>

            </div>

        </div>
    </div>
</div>

</body>
</html>
