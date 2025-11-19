<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (request.getAttribute("tasks") == null) {
        response.sendRedirect("tasks");
        return;
    }
%>
<%@ page import="java.util.*, com.todohub.servlets.Task" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ToDoHub</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #e3f2fd;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #1b3f73;
            background: #bbdefb;
            padding: 20px 0;
            margin: 0;
            font-size: 2em;
        }

        .container {
            width: 85%;
            margin: 30px auto;
            background: #fff;
            border-radius: 12px;
            padding: 25px;
        }

        .actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        .add a {
            padding: 10px 20px;
            background: #0d47a1;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .add a:hover,
        .add a:focus,
        .add a:active {
            background: #0d47a1 !important;
            color: #fff !important;
            text-decoration: none !important;
            outline: none !important;
            box-shadow: none !important;
        }

        .filter {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter form {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        select, input[type=submit], button {
            padding: 8px 12px;
            border-radius: 5px;
            border: 1px solid #90caf9;
            font-size: 15px;
        }

        input[type=submit], button {
            background: #0d47a1;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        input[type=submit]:hover,
        button:hover,
        input[type=submit]:focus,
        button:focus,
        input[type=submit]:active,
        button:active {
            background: #0d47a1 !important;
            color: #fff !important;
            outline: none !important;
            box-shadow: none !important;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
            border-radius: 8px;
        }

        th {
            background: #0d47a1;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        a.action-btn {
            padding: 6px 12px;
            border-radius: 5px;
            text-decoration: none;
            color: #fff;
            font-size: 14px;
            margin: 0 3px;
        }

        .edit-btn {
            background: #43a047;
        }

        .delete-btn {
            background: #e53935;
        }

        .no-task {
            text-align: center;
            padding: 20px;
            color: #757575;
        }
    </style>
</head>
<body>

<h1>My To-Do List</h1>

<div class="container">
    <div class="actions">
        <div class="add">
            <a href="add_task.jsp">+ Add New Task</a>
        </div>

        <div class="filter">
            <form action="filterTasks" method="get">
                <select name="status">
                    <option value="Done">Done</option>
                    <option value="Undone">Undone</option>
                </select>
                <input type="submit" value="Filter">
            </form>

            <form action="tasks" method="get">
                <button type="submit">Reset</button>
            </form>
        </div>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <%
            List<Task> tasks = (List<Task>) request.getAttribute("tasks");
            if (tasks != null && !tasks.isEmpty()) {
                for (Task t : tasks) {
        %>
        <tr>
            <td><%= t.getId() %></td>
            <td><%= t.getTitle() %></td>
            <td><%= t.getDescription() %></td>
            <td><%= t.getStatus() %></td>
            <td>
                <a class="action-btn edit-btn"
                   href="edit_task.jsp?id=<%= t.getId() %>&title=<%= t.getTitle() %>&description=<%= t.getDescription() %>&status=<%= t.getStatus() %>">Edit</a>
                <a class="action-btn delete-btn" href="deleteTask?id=<%= t.getId() %>">Delete</a>
            </td>
        </tr>
        <% } } else { %>
        <tr><td colspan="5" class="no-task">No tasks found.</td></tr>
        <% } %>
    </table>
</div>

</body>
</html>
