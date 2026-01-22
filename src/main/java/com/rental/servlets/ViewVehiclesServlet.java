package com.rental.servlets;

import com.rental.dao.VehicleDAO;
import com.rental.dto.Vehicle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/view-vehicles") //runing of the servlewt on tomcat server -> redirection 
public class ViewVehiclesServlet extends HttpServlet {
  // object of vehichle and establishing the connection to DB and fetching the data 
    private VehicleDAO vehicleDAO = new VehicleDAO();

    @Override     //send the get request to the page jsp 
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
        	
      // calling the dao to fetch the rows from the vehicle table -> list is the String or the input 
            List<Vehicle> list = vehicleDAO.getAllVehicles();
            req.setAttribute("vehicles", list);  // storing the list inside the request scope
     // pushing the request to jsp 
            req.getRequestDispatcher("view-vehicles.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("user-dashboard.jsp?error=vehicle_load_failed");
        }
    }
}
