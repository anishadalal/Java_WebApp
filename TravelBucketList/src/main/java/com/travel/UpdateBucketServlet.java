package com.travel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class UpdateBucketServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String place = req.getParameter("place");
        String desc = req.getParameter("description");
        boolean visited = req.getParameter("visited") != null;

        Bucket b = new Bucket(id, place, desc, visited);
        BucketDAO dao = new BucketDAO();
        dao.updateBucket(b);

        res.sendRedirect("viewBuckets");
    }
}
