<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.lms.model.Book" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Books</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #eef2f7;
        margin: 0;
        padding: 20px;
        color: #333;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    h2 {
        color: #497586;
        margin-bottom: 20px;
        text-align: center;
    }

    form {
        margin-bottom: 20px;
        text-align: center;
    }

    form input[type="text"] {
        padding: 8px;
        width: 200px;
        border: 1px solid #ccc;
        border-radius: 6px;
    }

    form input[type="submit"],
    form a.button {
        display: inline-block;
        padding: 8px 12px;
        font-size: 14px;
        font-weight: bold;
        text-align: center;
        text-decoration: none;
        background-color: #497586;
        color: #fff;
        border-radius: 6px;
        border: none;
        margin-left: 5px;
        line-height: normal;
    }

    table {
        border-collapse: collapse;
        width: 80%;
        margin-bottom: 20px;
    }

    th, td {
        border: 1px solid #333;
        padding: 10px;
        text-align: center;
    }

    th {
        background-color: #497586;
        color: #fff;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    a.action-link {
        text-decoration: none;
        color: #497586;
        font-weight: bold;
    }

    a#add-new {
        background-color: #497586;
        color: #fff;
        padding: 10px 15px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
    }
</style>
</head>
<body>

<h2>Books List</h2>

<form action="BookServlet" method="get">
    Filter by Genre: 
    <input type="text" name="genre" value="<%= request.getParameter("genre") != null ? request.getParameter("genre") : "" %>">
    <input type="submit" value="Filter">
    <a class="button" href="BookServlet?action=LIST">Reset</a>
</form>

<table>
    <tr>
        <th>ID</th><th>Title</th><th>Author</th><th>Genre</th><th>Action</th>
    </tr>

<%
List<Book> list = (List<Book>) request.getAttribute("books");
if (list != null && !list.isEmpty()) {
    for(Book b : list){
%>
<tr>
    <td><%= b.getId() %></td>
    <td><%= b.getTitle() %></td>
    <td><%= b.getAuthor() %></td>
    <td><%= b.getGenre() %></td>
    <td>
        <a class="action-link" href="BookServlet?action=EDIT&id=<%=b.getId()%>">Edit</a> |
        <a class="action-link" href="BookServlet?action=DELETE&id=<%=b.getId()%>">Delete</a>
    </td>
</tr>
<% 
    }
} else { 
%>
<tr>
    <td colspan="5">No books found.</td>
</tr>
<% } %>

</table>

<a id="add-new" href="add-book.jsp">Add New Book</a>

</body>
</html>
