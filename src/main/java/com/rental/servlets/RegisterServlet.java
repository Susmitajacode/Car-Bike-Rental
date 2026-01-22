package com.rental.servlets;

import com.rental.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Handles registration form POST requests.
 * Mapping: /register
 */
@WebServlet("/register") // redirecting to the register page 
public class RegisterServlet extends HttpServlet {
  
    private final UserDAO userDAO = new UserDAO(); // DAO instance used to perform DB work; DAO hides exceptions

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

                                                          // Read form fields (names must match the input name attributes in JSP)
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

                                                                         // Ask DAO to register user. DAO returns true/false (no exception bubbles up)
        boolean isRegistered = userDAO.register(name, email, password);
        if (isRegistered) {
            // req.getContextPath() is the webapp root (war name), avoids hardcoding
            resp.sendRedirect(req.getContextPath() + "/login.jsp?msg=registered");
        } else {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=registration_failed");
        }
    }
}

// Post-Redirect-Get pattern:
// If success -> redirect to login page with a success parameter
// If failure -> redirect back to register page with an error parameter