<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Add Vehicle</title></head>
<body>
<h2>Add Vehicle (Admin)</h2>
<form action="add-vehicle" method="post">
  Name: <input type="text" name="name" required><br>
  Type: <select name="type"><option>car</option><option>bike</option></select><br>
  Model: <input type="text" name="model"><br>
  Price per day: <input type="text" name="price"><br>
  <button type="submit">Add</button>
</form>
</body>
</html>
