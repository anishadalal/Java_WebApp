package com.travel;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.util.*;

public class ViewBucketsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        BucketDAO dao = new BucketDAO();
        List<Bucket> list = dao.getAllBuckets();
        req.setAttribute("buckets", list);
        RequestDispatcher rd = req.getRequestDispatcher("viewBuckets.jsp");
        rd.forward(req, res);
    }
}

