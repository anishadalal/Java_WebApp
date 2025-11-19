package com.sms.controller;

import com.sms.dao.StudentDAO;
import com.sms.model.Student;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class StudentServlet
 */
@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {
	//private static final long serialVersionUID = 1L;
       
	private StudentDAO dao;
    /**
     * @see HttpServlet#HttpServlet()
     */
    public StudentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see Servlet#init(ServletConfig)
	 */
	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
		dao = new StudentDAO();
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		String action = req.getParameter("action");

        switch (action == null ? "LIST" : action) {
            case "LIST":
                req.setAttribute("students", dao.getAllStudents());
                RequestDispatcher rd = req.getRequestDispatcher("list-students.jsp");
                rd.forward(req, res);
                break;

            case "EDIT":
                int id = Integer.parseInt(req.getParameter("id"));
                Student s = dao.getStudent(id);
                req.setAttribute("student", s);
                req.getRequestDispatcher("edit-student.jsp").forward(req, res);
                break;

            case "DELETE":
                dao.deleteStudent(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect("StudentServlet");
                break;
        }
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
		String id = req.getParameter("id");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String course = req.getParameter("course");

        if (id == null || id.isEmpty()) {
            dao.insertStudent(new Student(0, name, email, course));
        } else {
            dao.updateStudent(new Student(Integer.parseInt(id), name, email, course));
        }

        res.sendRedirect("StudentServlet");
	}

}