<%@ page import="java.util.*, com.todohub.servlets.Task" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Tasks - ToDoHub</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f9f9;
            padding: 40px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            background: white;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px 18px;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) { background-color: #f2f2f2; }
        a.button {
            display: inline-block;
            margin: 10px;
            padding: 10px 16px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }
        a.button:hover {
            background-color: #0056b3;
        }
        .container {
            text-align: center;
        }
    </style>
</head>
<body>
    <h2>Task List</h2>
    <div class="container">
        <a href="add_task.jsp" class="button">Add New Task</a>
    </div>
    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Status</th>
            <th>Actions</th>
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
                <a href="edit_task.jsp?id=<%= t.getId() %>&title=<%= t.getTitle() %>&description=<%= t.getDescription() %>&status=<%= t.getStatus() %>" class="button">Edit</a>
                <a href="deleteTask?id=<%= t.getId() %>" class="button" style="background-color:#dc3545;">Delete</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr><td colspan="5">No tasks available.</td></tr>
        <% } %>
    </table>
</body>
</html>
