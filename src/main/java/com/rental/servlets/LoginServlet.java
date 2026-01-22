//----    ------


package com.rental.servlets;

import com.rental.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            int userId = userDAO.login(email, password);//checks db->return positive if cadrientials matches 

            if (userId > 0) {
            	//session is server side storage in terms of cookie that is sent to the browser 
                HttpSession session = req.getSession();//reuesting a http session or getting it 
                session.setAttribute("userId", userId);//stores id in session for other ages to checks in 
                session.setAttribute("email", email);
                resp.sendRedirect(req.getContextPath() + "/user-dashboard.jsp");
            } else {
                resp.sendRedirect(req.getContextPath() + "/login.jsp?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=exception");
        }
    }
}


//req.getSession() — creates (or returns) an HTTP session. Session is server-side storage keyed by a cookie JSESSIONID sent to the browser.
//session.setAttribute("userId", userId) — store user identification in session so other pages can check login state.
//session.setAttribute("email", email) — optional, convenient for displaying “Logged in as …”.
//Redirect to dashboard. Dashboard checks session and displays user-specific content.
//If login failed (userId <= 0), redirect back to login with an error flag so JSP can show a message.