package com.lms.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.lms.model.Book;

public class BookDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/librarydb";
    private String jdbcUsername = "root";
    private String jdbcPassword = "743426";

    private static final String INSERT_SQL = "INSERT INTO books(title, author, genre) VALUES(?,?,?)";
    private static final String SELECT_ALL = "SELECT * FROM books";
    private static final String SELECT_BY_ID = "SELECT * FROM books WHERE id=?";
    private static final String SELECT_BY_GENRE = "SELECT * FROM books WHERE genre=?";
    private static final String UPDATE_SQL = "UPDATE books SET title=?, author=?, genre=? WHERE id=?";
    private static final String DELETE_SQL = "DELETE FROM books WHERE id=?";

    protected Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) { e.printStackTrace(); }
        return con;
    }

    public void insertBook(Book b) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getGenre());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public List<Book> getAllBooks() {
        List<Book> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Book(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("genre")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public List<Book> getBooksByGenre(String genre) {
        List<Book> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_GENRE)) {

            ps.setString(1, genre);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Book(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("genre")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Book getBook(int id) {
        Book b = null;
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                b = new Book(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("genre")
                );
            }
        } catch (Exception e) { e.printStackTrace(); }
        return b;
    }

    public void updateBook(Book b) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_SQL)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getAuthor());
            ps.setString(3, b.getGenre());
            ps.setInt(4, b.getId());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public void deleteBook(int id) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_SQL)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
