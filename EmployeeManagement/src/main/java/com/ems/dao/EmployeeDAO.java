package com.ems.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.ems.model.Employee;

public class EmployeeDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/employeedb";
    private String jdbcUsername = "root";
    private String jdbcPassword = "743426";

    private static final String INSERT_SQL = "INSERT INTO employee(name, email, department) VALUES (?,?,?)";
    private static final String SELECT_ALL = "SELECT * FROM employee";
    private static final String SELECT_BY_ID = "SELECT * FROM employee WHERE id=?";
    private static final String UPDATE_SQL = "UPDATE employee SET name=?, email=?, department=? WHERE id=?";
    private static final String DELETE_SQL = "DELETE FROM employee WHERE id=?";

    Connection con = null;

    protected Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) { e.printStackTrace(); }
        return con;
    }

    public void insertEmployee(Employee e) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {
            ps.setString(1, e.getName());
            ps.setString(2, e.getEmail());
            ps.setString(3, e.getDepartment());
            ps.executeUpdate();
        } catch (Exception ex) { ex.printStackTrace(); }
    }

    public List<Employee> getAllEmployees() {
        List<Employee> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Employee(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("department")
                ));
            }
        } catch (Exception ex) { ex.printStackTrace(); }
        return list;
    }

    public Employee getEmployee(int id) {
        Employee e = null;
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                e = new Employee(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("department")
                );
            }
        } catch (Exception ex) { ex.printStackTrace(); }
        return e;
    }

    public void updateEmployee(Employee e) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_SQL)) {

            ps.setString(1, e.getName());
            ps.setString(2, e.getEmail());
            ps.setString(3, e.getDepartment());
            ps.setInt(4, e.getId());
            ps.executeUpdate();
        } catch (Exception ex) { ex.printStackTrace(); }
    }

    public void deleteEmployee(int id) {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_SQL)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception ex) { ex.printStackTrace(); }
    }
}
