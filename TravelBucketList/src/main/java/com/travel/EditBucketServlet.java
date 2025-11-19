package com.travel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class EditBucketServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        BucketDAO dao = new BucketDAO();
        Bucket b = dao.getBucketById(id);
        req.setAttribute("bucket", b);
        RequestDispatcher rd = req.getRequestDispatcher("editBucket.jsp");
        rd.forward(req, res);
    }
}
