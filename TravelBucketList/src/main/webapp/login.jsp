<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f6f0ff; 
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-box {
            width: 360px;
            padding: 40px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: none; /* Same style */
            text-align: center;
        }

        h2 {
            font-size: 30px;
            color: #444;
            margin-bottom: 25px;
        }

        input[type="text"], 
        input[type="password"] {
            width: 90%;
            padding: 12px;
            margin: 12px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        button {
            width: 95%;
            padding: 14px;
            font-size: 17px;
            font-weight: bold;
            background-color: #b39ddb; 
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;

            /* No effects */
            transition: none;
            box-shadow: none;
        }

        button:hover,
        button:focus,
        button:active {
            background-color: #b39ddb !important;
            text-decoration: none !important;
            box-shadow: none !important;
        }

        .error {
            color: red;
            margin-top: 15px;
            font-size: 14px;
        }
    </style>

</head>
<body>

<div class="login-box">
    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <input type="text" name="username" placeholder="Enter Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <button type="submit">Login</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>
</div>

</body>
</html>
