<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to bottom right, #f0f4f7, #d9e2ec);
        }

        .navbar {
            background-color: #2c3e50;
            overflow: hidden;
            padding: 14px 20px;
        }

        .navbar a {
            float: left;
            color: #ecf0f1;
            text-align: center;
            padding: 10px 16px;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            transition: background 0.3s;
        }

        .navbar a:hover {
            background-color: #34495e;
            color: white;
        }

        .navbar a.logout {
            float: right;
            background-color: #e74c3c;
            border-radius: 4px;
        }

        .dashboard-container {
            text-align: center;
            margin-top: 100px;
        }

        h1 {
            color: #2c3e50;
        }

        .button-group {
            margin-top: 40px;
        }

        .button-group a {
            display: inline-block;
            margin: 10px;
            padding: 16px 30px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            transition: background-color 0.3s ease;
            box-shadow: 2px 2px 10px rgba(0, 0, 0, 0.1);
        }

        .button-group a:hover {
            background-color: #217dbb;
        }

        .button-group a.logout-btn {
            background-color: #e74c3c;
        }

        .button-group a.logout-btn:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
       <h1>Admin</h1>
    </div>

    <!-- Dashboard Welcome Section -->
    <div class="dashboard-container">
        <h1>Welcome to the Admin Dashboard</h1>
        <p>Manage your products and orders with ease!</p>

        <div class="button-group">
            <a href="AddProduct.jsp">➕ Add Product</a>
            <a href="viewproducts.jsp">📦 View Products</a>
            <a href="ProductList.jsp">🛒 Product List</a>
            <a href="orders.jsp">📝 Orders</a> <!-- Orders Button -->
            <a href="index.jsp" class="logout-btn">🚪 Logout</a>
        </div>
    </div>

</body>
</html>
