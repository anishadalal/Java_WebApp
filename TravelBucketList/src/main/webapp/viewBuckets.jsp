<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.travel.Bucket" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Bucket List</title>

    <style>
        body {
            font-family: Segoe UI, Tahoma, Geneva, Verdana, sans-serif;
            background: #f6f0ff;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 900px;
            margin: 80px auto;
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            font-size: 32px;
            color: #444;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 10px 5px;
            font-size: 14px;
            font-weight: bold;
            color: #fff;
            background-color: #b39ddb;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;

            transition: none;
            box-shadow: none;
        }

        .btn:hover,
        .btn:focus,
        .btn:active {
            background-color: #b39ddb !important;
            text-decoration: none !important;
            box-shadow: none !important;
            transform: none !important;
            outline: none !important;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #fff;
            box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #b39ddb;
            color: #fff;
            font-size: 16px;
        }

        .top-link {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>
<div class="container">

    <h2>Travel Bucket List</h2>

    <div class="top-link">
        <a href="addBucket.jsp" class="btn">Add New Place</a>
    </div>

    <table>
        <tr>
            <th>ID</th>
            <th>Place</th>
            <th>Description</th>
            <th>Visited</th>
            <th>Actions</th>
        </tr>

        <%
            List<Bucket> list = (List<Bucket>) request.getAttribute("buckets");
            for (Bucket b : list) {
        %>
        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getPlace() %></td>
            <td><%= b.getDescription() %></td>
            <td><%= b.isVisited() ? "Yes" : "No" %></td>
            <td>
                <a href="editBucket?id=<%= b.getId() %>" class="btn">Edit</a>
                <a href="deleteBucket?id=<%= b.getId() %>" class="btn">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

    <div class="top-link">
        <a href="index.jsp" class="btn">Back</a>
    </div>

</div>
</body>
</html>
