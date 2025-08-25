<%@ page import="java.sql.*, java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Cart</title>
  <style>
    body { font-family: Arial; background: #f5f5f5; margin: 0; padding: 0; }
    h1 { text-align: center; padding: 20px; }
    .cart-container {
      width: 90%;
      max-width: 1000px;
      margin: auto;
    }
    .cart-item {
      display: flex;
      background: white;
      margin: 10px 0;
      padding: 15px;
      border-radius: 8px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .cart-item img {
      height: 120px;
      width: 120px;
      object-fit: cover;
      border-radius: 8px;
      margin-right: 20px;
    }
    .details {
      flex: 1;
    }
    .remove-btn {
      display: inline-block;
      margin-top: 8px;
      background-color: #f44336;
      color: white;
      padding: 6px 10px;
      border-radius: 4px;
      text-decoration: none;
      font-size: 14px;
    }
    .remove-btn:hover {
      background-color: #d32f2f;
    }
    .price {
      font-weight: bold;
      color: green;
    }
    .back-btn {
      margin: 20px;
      padding: 10px 20px;
      background-color: #2196F3;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      font-size: 16px;
    }
    .back-btn:hover {
      background-color: #1976D2;
    }
  </style>
</head>
<body>
<h1>🛒 Your Cart</h1>

<!-- Back Button -->
<a href="javascript:history.back()" class="back-btn">Back</a>

<div class="cart-container">

<%
    double totalAmount = 0;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");

        String sql = "SELECT p.name, p.price, p.description, p.image, c.quantity, c.product_id " +
                     "FROM cart c JOIN products p ON c.product_id = p.id";
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery(sql);

        while (rs.next()) {
            String name = rs.getString("name");
            String desc = rs.getString("description");
            double price = rs.getDouble("price");
            int quantity = rs.getInt("quantity");
            int productId = rs.getInt("product_id");

            // Add price * quantity to the total amount
            totalAmount += price * quantity;

            Blob imageBlob = rs.getBlob("image");
            String base64Image = "";
            if (imageBlob != null) {
                byte[] bytes = imageBlob.getBytes(1, (int) imageBlob.length());
                base64Image = Base64.getEncoder().encodeToString(bytes);
            }
%>

  <div class="cart-item">
    <% if (!base64Image.isEmpty()) { %>
      <img src="data:image/jpeg;base64,<%= base64Image %>" />
    <% } else { %>
      <img src="https://via.placeholder.com/120x120?text=No+Image" />
    <% } %>
    <div class="details">
      <h3><%= name %></h3>
      <p><%= desc %></p>
      <p class="price">₹<%= price %> x <%= quantity %> = ₹<%= price * quantity %></p>
      <a class="remove-btn" href="RemoveFromCart.jsp?product_id=<%= productId %>">Remove ❌</a>
    </div>
  </div>

<%
        }

        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception e) {
%>
  <p style="color:red;">Error: <%= e.getMessage() %></p>
<%
    }
%>

<!-- Total price and Buy Now button -->
<div style="text-align:center; margin-top: 30px;">
  <h2>Total: ₹<%= totalAmount %></h2>
  <form action="buy.jsp" method="post">
    <input type="hidden" name="total" value="<%= totalAmount %>" />
    <button type="submit" style="padding: 12px 30px; font-size: 18px; background-color: #4CAF50; color: white; border: none; border-radius: 5px; cursor: pointer;">Buy Now</button>
  </form>
</div>

</div>
</body>
</html>
