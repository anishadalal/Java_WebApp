<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Students</title>
</head>
<body>
<%@ page import="java.util.*,com.sms.model.Student" %>

<h2>Students List</h2>

<table border="1">
    <tr>
        <th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Action</th>
    </tr>

<%
List<Student> list = (List<Student>) request.getAttribute("students");
for(Student s : list){
%>
<tr>
    <td><%=s.getId()%></td>
    <td><%=s.getName()%></td>
    <td><%=s.getEmail()%></td>
    <td><%=s.getCourse()%></td>
    <td>
        <a href="StudentServlet?action=EDIT&id=<%=s.getId()%>">Edit</a> |
        <a href="StudentServlet?action=DELETE&id=<%=s.getId()%>">Delete</a>
    </td>
</tr>
<% } %>

</table>

<br>
<a href="add-student.jsp">Add New Student</a>

</body>
</html>