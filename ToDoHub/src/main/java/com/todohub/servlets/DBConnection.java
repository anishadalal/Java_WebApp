package com.todohub.servlets;
import java.sql.*;

public class DBConnection {
    private static Connection conn;

    public static Connection getConnection() throws SQLException {
        if (conn == null || conn.isClosed()) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/todohub", "root", "743426");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return conn;
    }
}
