<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Travel Bucket List</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f6f0ff; 
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 800px;
            margin: 80px auto;
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: none;
            text-align: center;
        }

        h2 {
            font-size: 36px;
            color: #444;
            margin-bottom: 40px;
            text-shadow: none;
        }

        .btn {
            display: inline-block;
            padding: 15px 30px;
            margin: 10px;
            font-size: 18px;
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
            transform: none !important;
            box-shadow: none !important;
        }
    </style>
</head>

<body>
    <div class="container">
        <h2>Welcome to My Travel Bucket List</h2>

        <a href="addBucket.jsp" class="btn">Add New Place</a>
        <a href="viewBuckets" class="btn">View Bucket List</a>
    </div>
</body>
</html>
