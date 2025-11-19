<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management System</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #eef2f7;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        text-align: center;
        color: #333;
    }

    .container {
        text-align: center;
    }

    h2 {
        color: #497586;
        margin-bottom: 30px;
    }

    .nav-links a {
        display: inline-block;
        padding: 12px 25px;
        margin: 10px;
        background-color: #497586;
        color: #fff;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
        transition: 0.3s;
    }

    .nav-links a:hover {
        background-color: #35555e;
    }

</style>
</head>
<body>

<div class="container">
    <h2>Library Management System</h2>
    <div class="nav-links">
        <a href="BookServlet?action=LIST">View Books</a>
        <a href="add-book.jsp">Add Book</a>
    </div>
</div>

</body>
</html>
