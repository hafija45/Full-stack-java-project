<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Seller Order List</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      padding: 0;
      background-color: #f4f7f9;
    }

    h1 {
      text-align: center;
      color: #2c3e50;
      padding: 30px 0 10px;
      font-size: 32px;
      margin: 0;
    }
    .back-btn {
            background-color: #3498db;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 16px;
            margin: 20px 0;
            display: block;
            width: 200px;
            text-align: center;
            margin-left: auto;
            margin-right: auto;
        }

        .back-btn:hover {
            background-color: #2980b9;
        }

    .container {
      width: 90%;
      max-width: 900px;
      margin: 20px auto;
    }

    .order {
      background-color: #ffffff;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      padding: 20px;
      margin-bottom: 20px;
      transition: transform 0.2s ease;
    }

    .order:hover {
      transform: scale(1.01);
    }

    .order h3 {
      margin-top: 0;
      color: #2980b9;
    }

    .order p {
      margin: 6px 0;
      font-size: 16px;
      color: #555;
    }

    hr {
      border: 0;
      border-top: 1px solid #ddd;
      margin: 15px 0;
    }

    @media (max-width: 600px) {
      .order p {
        font-size: 14px;
      }

      h1 {
        font-size: 26px;
      }
    }
  </style>
</head>
<body>

<h1>📦 Orders for Seller</h1>

<div class="container">
<%
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");

        String query = "SELECT o.order_id, o.customer_id, o.total_amount, o.order_date, oi.product_id, oi.quantity, oi.price " +
                       "FROM orders o JOIN order_items oi ON o.order_id = oi.order_id ORDER BY o.order_date DESC";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(query);

        while (rs.next()) {
            int orderId = rs.getInt("order_id");
            int customerId = rs.getInt("customer_id");
            double totalAmount = rs.getDouble("total_amount");
            Timestamp orderDate = rs.getTimestamp("order_date");
            int productId = rs.getInt("product_id");
            int quantity = rs.getInt("quantity");
            double price = rs.getDouble("price");
%>
  <div class="order">
    <h3>Order ID: <%= orderId %></h3>
    <p><strong>Customer ID:</strong> <%= customerId %></p>
    <p><strong>Order Date:</strong> <%= orderDate %></p>
    <p><strong>Total Amount:</strong> ₹<%= totalAmount %></p>
    <hr/>
    <p><strong>Product ID:</strong> <%= productId %></p>
    <p><strong>Quantity:</strong> <%= quantity %></p>
    <p><strong>Price per unit:</strong> ₹<%= price %></p>
  </div>
<%
        }

        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception e) {
        out.println("<p style='color:red; text-align:center;'>Failed to load orders: " + e.getMessage() + "</p>");
    }
%>

<a href="AdminDash.jsp" class="back-btn">← Back to Dashboard</a>

</div>

</body>
</html>
