<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product Deleted</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f2f2f2;
            text-align: center;
            padding: 50px;
        }

        .message-box {
            display: inline-block;
            background-color: #e0f7e9;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .message-box h2 {
            margin-bottom: 20px;
        }

        .btn {
            background-color: #2e7d32;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
        }

        .btn:hover {
            background-color: #1b5e20;
        }
    </style>
</head>
<body>

    <div class="message-box">
        <h2>✅ Product Deleted Successfully!</h2>
        <a href="ProductList.jsp" class="btn">View Products</a>
    </div>

</body>
</html>
