package com.todohub.servlets;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    private static final String CORRECT_USERNAME = "admin";
    private static final String CORRECT_PASSWORD = "56789";  // password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uname = request.getParameter("username");
        String pass = request.getParameter("password");

        if (uname.equals(CORRECT_USERNAME) && pass.equals(CORRECT_PASSWORD)) {
            
            response.sendRedirect("index.jsp");
        } else {
            
            request.setAttribute("error", "Invalid Username or Password!");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }
    }
}
