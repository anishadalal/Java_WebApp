<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Employees</title>
</head>
<body>
<%@ page import="java.util.*,com.ems.model.Employee" %>

<h2>Employees List</h2>

<table border="1">
    <tr>
        <th>ID</th><th>Name</th><th>Email</th><th>Department</th><th>Action</th>
    </tr>

<%
List<Employee> list = (List<Employee>) request.getAttribute("employees");
for(Employee e : list){
%>
<tr>
    <td><%=e.getId()%></td>
    <td><%=e.getName()%></td>
    <td><%=e.getEmail()%></td>
    <td><%=e.getDepartment()%></td>
    <td>
        <a href="EmployeeServlet?action=EDIT&id=<%=e.getId()%>">Edit</a> |
        <a href="EmployeeServlet?action=DELETE&id=<%=e.getId()%>">Delete</a>
    </td>
</tr>
<% } %>

</table>

<br>
<a href="add-employee.jsp">Add New Employee</a>

</body>
</html>
