<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student Detail</title>
</head>
<body>
<%@ page import="com.sms.model.Student" %>
<%
Student s = (Student) request.getAttribute("student");
%>

<form action="StudentServlet" method="post">
    <input type="hidden" name="id" value="<%=s.getId()%>">

    Name: <input type="text" name="name" value="<%=s.getName()%>"><br>
    Email: <input type="text" name="email" value="<%=s.getEmail()%>"><br>
    Course: <input type="text" name="course" value="<%=s.getCourse()%>"><br>

    <input type="submit" value="Update Student">
</form>

</body>
</html>