<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Task</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #d8eaff; 
            margin: 0;
            padding: 0;
        }

        .container {
            width: 420px;
            background: #ffffff;
            margin: 70px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #1b3f73;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
            color: #1f4e8c;
        }

        input[type="text"], select {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #9abbee;
            border-radius: 6px;
            font-size: 14px;
            background-color: #f0f6ff;
        }

        input[type="text"]:focus, select:focus {
            border-color: #3e7ad7;
            outline: none;
        }

        input[type="submit"] {
            width: 100%;
            margin-top: 22px;
            background-color: #28a745; 
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        a.back {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #0a4dbf;
            text-decoration: none;
            font-weight: bold;
        }

        a.back:hover {
            text-decoration: underline;
        }
    </style>

</head>

<body>
    <div class="container">
        <h2>Edit Task</h2>

        <form action="editTask" method="post">
            <input type="hidden" name="id" value="<%= request.getParameter("id") %>">

            <label for="title">Title:</label>
            <input type="text" id="title" name="title" 
                   value="<%= request.getParameter("title") %>" required>

            <label for="description">Description:</label>
            <input type="text" id="description" name="description" 
                   value="<%= request.getParameter("description") %>" required>

            <label for="status">Status:</label>
            <select id="status" name="status">
                <option value="Done" <%= "Done".equals(request.getParameter("status")) ? "selected" : "" %>>Done</option>
                <option value="Undone" <%= "Undone".equals(request.getParameter("status")) ? "selected" : "" %>>Undone</option>
            </select>

            <input type="submit" value="Update Task">
        </form>

        <a href="index.jsp" class="back">Back to Home</a>
    </div>
</body>
</html>
