<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #e3f2fd;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-box {
            width: 360px;
            padding: 25px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            text-align: center;
        }

        h2 {
            color: #1b3f73;
            background: #bbdefb;
            padding: 12px 0;
            margin: -25px -25px 20px -25px;
            border-radius: 12px 12px 0 0;
            font-size: 1.5em;
        }

        input[type="text"], input[type="password"] {
            width: 90%;
            padding: 10px;
            margin: 12px 0;
            border-radius: 6px;
            border: 1px solid #90caf9;
            font-size: 15px;
        }

        button {
            width: 95%;
            padding: 10px;
            background: #0d47a1;
            color: #fff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            margin-top: 5px;
        }

        /* Remove hover/focus effects (match theme) */
        button:hover,
        button:focus,
        button:active {
            background: #0d47a1 !important;
            color: #fff !important;
            outline: none !important;
            box-shadow: none !important;
        }

        .error {
            margin-top: 15px;
            color: red;
        }
    </style>

</head>
<body>

<div class="login-box">
    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <input type="text" name="username" placeholder="Enter Username" required><br>
        <input type="password" name="password" placeholder="Enter Password" required><br>
        <button type="submit">Login</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>
</div>

</body>
</html>
