<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.rental.dto.Vehicle" %>

<!DOCTYPE html>
<html>
<head>
    <title>Available Vehicles</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f7fb;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 90%;
            margin: 30px auto;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .card h3 {
            margin: 0;
            color: #0056d2;
        }
        .price {
            font-size: 18px;
            color: #222;
            font-weight: bold;
        }
    </style>
</head>

<body>

<h1>Available Vehicles</h1>

<div class="container">
    <div class="grid">

        <%
            List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
            if (vehicles == null || vehicles.isEmpty()) {
        %>
            <h3>No vehicles found.</h3>
        <%
            } else {
                for (Vehicle v : vehicles) {
        %>
            <div class="card">
                <h3><%= v.getName() %> (<%= v.getType() %>)</h3>
                <p>Model: <%= v.getModel() %></p>
                <p class="price">₹ <%= v.getPricePerDay() %> / day</p>
            </div>
        <%
                }
            }
        %>

    </div>
</div>

</body>
</html>
