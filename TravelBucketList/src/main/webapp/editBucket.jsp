<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.travel.Bucket" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Place</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f6f0ff;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 700px;
            margin: 80px auto;
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: none;
        }

        h2 {
            text-align: center;
            font-size: 32px;
            color: #444;
            margin-bottom: 30px;
            text-shadow: none;
        }

        label {
            display: block;
            font-weight: bold;
            margin-top: 15px;
            color: #555;
        }

        input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }

        textarea {
            height: 100px;
            resize: none;
        }

        input[type="checkbox"] {
            transform: scale(1.2);
            margin-top: 10px;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            margin: 15px 10px 0 0;
            font-size: 16px;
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
            box-shadow: none !important;
            transform: none !important;
            text-decoration: none !important;
        }

        .form-buttons {
            text-align: center;
        }
    </style>
</head>

<body>
<div class="container">

<%
    Bucket b = (Bucket) request.getAttribute("bucket");
%>

    <h2>Edit Place</h2>

    <form action="updateBucket" method="post">
        <input type="hidden" name="id" value="<%= b.getId() %>">

        <label for="place">Place Name:</label>
        <input type="text" name="place" id="place" value="<%= b.getPlace() %>" required>

        <label for="description">Description:</label>
        <textarea name="description" id="description" required><%= b.getDescription() %></textarea>

        <label>
            <input type="checkbox" name="visited" <%= b.isVisited() ? "checked" : "" %>> Visited
        </label>

        <div class="form-buttons">
            <input type="submit" value="Update Place" class="btn">
            <a href="viewBuckets" class="btn">Back</a>
        </div>
    </form>

</div>
</body>
</html>
