<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Order Confirmation</title>
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #e0f7fa, #f1f8e9);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .confirmation-box {
      background: #fff;
      padding: 40px 30px;
      border-radius: 16px;
      max-width: 600px;
      width: 90%;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
      text-align: center;
    }

    .confirmation-box h1 {
      color: #2ecc71;
      font-size: 36px;
      margin-bottom: 20px;
    }

    .confirmation-box p {
      font-size: 18px;
      color: #444;
      margin: 10px 0;
    }

    .confirmation-box p strong {
      color: #2c3e50;
      font-weight: 600;
    }

    .button {
      display: inline-block;
      margin: 25px 10px 0;
      padding: 12px 28px;
      background-color: #3498db;
      color: #fff;
      text-decoration: none;
      border-radius: 8px;
      font-size: 16px;
      font-weight: 600;
      transition: all 0.3s ease-in-out;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .button:hover {
      background-color: #2980b9;
      transform: translateY(-2px);
    }

    .logout {
      background-color: #e74c3c;
    }

    .logout:hover {
      background-color: #c0392b;
    }

    @media (max-width: 480px) {
      .confirmation-box h1 {
        font-size: 28px;
      }
      .confirmation-box p {
        font-size: 16px;
      }
      .button {
        padding: 10px 20px;
        font-size: 15px;
      }
    }
  </style>
</head>
<body>

<%
    double totalAmount = Double.parseDouble(request.getParameter("total"));
    int customerId = 1; // Replace this with session-based customer ID retrieval as needed

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");

        String orderQuery = "INSERT INTO orders (customer_id, total_amount) VALUES (?, ?)";
        PreparedStatement orderStmt = conn.prepareStatement(orderQuery, Statement.RETURN_GENERATED_KEYS);
        orderStmt.setInt(1, customerId);
        orderStmt.setDouble(2, totalAmount);
        orderStmt.executeUpdate();

        ResultSet rs = orderStmt.getGeneratedKeys();
        int orderId = 0;
        if (rs.next()) {
            orderId = rs.getInt(1);
        }

        String cartQuery = "SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id = p.id";
        Statement cartStmt = conn.createStatement();
        ResultSet cartRs = cartStmt.executeQuery(cartQuery);

        while (cartRs.next()) {
            int productId = cartRs.getInt("product_id");
            int quantity = cartRs.getInt("quantity");
            double price = cartRs.getDouble("price");

            String orderItemQuery = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
            PreparedStatement orderItemStmt = conn.prepareStatement(orderItemQuery);
            orderItemStmt.setInt(1, orderId);
            orderItemStmt.setInt(2, productId);
            orderItemStmt.setInt(3, quantity);
            orderItemStmt.setDouble(4, price);
            orderItemStmt.executeUpdate();
        }

        // Clear cart
        String clearCartQuery = "DELETE FROM cart";
        Statement clearCartStmt = conn.createStatement();
        clearCartStmt.executeUpdate(clearCartQuery);

        cartRs.close();
        cartStmt.close();
        orderStmt.close();
        conn.close();
    } catch (Exception e) {
        out.println("<p style='color:red; text-align:center;'>❌ Failed to place order: " + e.getMessage() + "</p>");
    }
%>

<!-- Order Confirmation Section -->
<div class="confirmation-box">
  <h1>🎉 Order Placed Successfully!</h1>
  <p>Thank you for shopping with us.</p>
  <p><strong>Total Paid:</strong> ₹<%= totalAmount %></p>

  <a class="button" href="welcome.jsp">← Back to Products</a>
  <a class="button logout" href="index.jsp">Logout</a>
</div>

</body>
</html>
