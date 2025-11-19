<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book Detail</title>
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
        background-color: #fff;
        padding: 20px 30px;
        border-radius: 8px;
        box-shadow: 0 0 5px #ccc;
        display: flex;
        flex-direction: column;
        width: 300px;
    }

    form label {
        margin-top: 10px;
        margin-bottom: 5px;
        font-weight: bold;
        color: #497586;
    }

    form input[type="text"] {
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 6px;
    }

    form input[type="submit"] {
        margin-top: 20px;
        padding: 10px 15px;
        border: none;
        border-radius: 6px;
        background-color: #497586;
        color: #fff;
        font-weight: bold;
    }
</style>
</head>
<body>

<h2>Edit Book Detail</h2>

<%@ page import="com.lms.model.Book" %>
<%
Book b = (Book) request.getAttribute("book");
%>

<form action="BookServlet" method="post">
    <input type="hidden" name="id" value="<%=b.getId()%>">

    <label>Title:</label>
    <input type="text" name="title" value="<%=b.getTitle()%>">

    <label>Author:</label>
    <input type="text" name="author" value="<%=b.getAuthor()%>">

    <label>Genre:</label>
    <input type="text" name="genre" value="<%=b.getGenre()%>">

    <input type="submit" value="Update Book">
</form>

</body>
</html>
