<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>
</head>
<body>
<form action="EmployeeServlet" method="post">
    Name: <input type="text" name="name"><br>
    Email: <input type="text" name="email"><br>
    Department: <input type="text" name="department"><br>
    <input type="submit" value="Add Employee">
</form>

</body>
</html>
