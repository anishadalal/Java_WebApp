package com.travel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddBucketServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        String place = req.getParameter("place");
        String desc = req.getParameter("description");
        boolean visited = req.getParameter("visited") != null;

        Bucket b = new Bucket();
        b.setPlace(place);
        b.setDescription(desc);
        b.setVisited(visited);

        BucketDAO dao = new BucketDAO();
        dao.addBucket(b);

        res.sendRedirect("viewBuckets");
    }
}
