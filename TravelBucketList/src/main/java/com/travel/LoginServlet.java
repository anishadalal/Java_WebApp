package com.travel;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {

    private static final String CORRECT_USERNAME = "admin";
    private static final String CORRECT_PASSWORD = "56789"; 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        if (user.equals(CORRECT_USERNAME) && pass.equals(CORRECT_PASSWORD)) {
            response.sendRedirect("index.jsp");
        } else {
            request.setAttribute("error", "Invalid username or password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
