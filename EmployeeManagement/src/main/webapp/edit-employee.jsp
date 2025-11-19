<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee Detail</title>
</head>
<body>
<%@ page import="com.ems.model.Employee" %>
<%
Employee e = (Employee) request.getAttribute("employee");
%>

<form action="EmployeeServlet" method="post">
    <input type="hidden" name="id" value="<%=e.getId()%>">

    Name: <input type="text" name="name" value="<%=e.getName()%>"><br>
    Email: <input type="text" name="email" value="<%=e.getEmail()%>"><br>
    Department: <input type="text" name="department" value="<%=e.getDepartment()%>"><br>

    <input type="submit" value="Update Employee">
</form>

</body>
</html>
