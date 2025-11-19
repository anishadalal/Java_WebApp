package com.ems.controller;

import com.ems.dao.EmployeeDAO;
import com.ems.model.Employee;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class EmployeeServlet
 */
@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {
    // private static final long serialVersionUID = 1L;

    private EmployeeDAO dao;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public EmployeeServlet() {
        super();
    }

    /**
     * @see Servlet#init(ServletConfig)
     */
    public void init(ServletConfig config) throws ServletException {
        dao = new EmployeeDAO();
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");

        switch (action == null ? "LIST" : action) {
            case "LIST":
                req.setAttribute("employees", dao.getAllEmployees());
                RequestDispatcher rd = req.getRequestDispatcher("list-employees.jsp");
                rd.forward(req, res);
                break;

            case "EDIT":
                int id = Integer.parseInt(req.getParameter("id"));
                Employee e = dao.getEmployee(id);
                req.setAttribute("employee", e);
                req.getRequestDispatcher("edit-employee.jsp").forward(req, res);
                break;

            case "DELETE":
                dao.deleteEmployee(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect("EmployeeServlet");
                break;
        }
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String id = req.getParameter("id");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String department = req.getParameter("department");

        if (id == null || id.isEmpty()) {
            dao.insertEmployee(new Employee(0, name, email, department));
        } else {
            dao.updateEmployee(new Employee(Integer.parseInt(id), name, email, department));
        }

        res.sendRedirect("EmployeeServlet");
    }
}
