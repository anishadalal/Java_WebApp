package com.travel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class DeleteBucketServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        BucketDAO dao = new BucketDAO();
        dao.deleteBucket(id);

        res.sendRedirect("viewBuckets");
    }
}
