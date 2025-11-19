package com.lms.controller;

import com.lms.dao.BookDAO;
import com.lms.model.Book;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {
    private BookDAO dao;

    public void init() {
        dao = new BookDAO();
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        String genreFilter = req.getParameter("genre");

        if ("EDIT".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Book b = dao.getBook(id);
            req.setAttribute("book", b);
            req.getRequestDispatcher("edit-book.jsp").forward(req, res);
        } else if ("DELETE".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            dao.deleteBook(id);
            res.sendRedirect("BookServlet?action=LIST");
        } else { // LIST
            List<Book> books;
            if (genreFilter != null && !genreFilter.trim().isEmpty()) {
                books = dao.getBooksByGenre(genreFilter);
            } else {
                books = dao.getAllBooks();
            }
            req.setAttribute("books", books);
            RequestDispatcher rd = req.getRequestDispatcher("list-books.jsp");
            rd.forward(req, res);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String id = req.getParameter("id");
        String title = req.getParameter("title");
        String author = req.getParameter("author");
        String genre = req.getParameter("genre");

        if (id == null || id.isEmpty()) {
            dao.insertBook(new Book(0, title, author, genre));
        } else {
            dao.updateBook(new Book(Integer.parseInt(id), title, author, genre));
        }

        res.sendRedirect("BookServlet?action=LIST");
    }
}
