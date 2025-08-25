<%@ page import="java.sql.*" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>E-Commerce | Products</title>
  <style>
    * {
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', sans-serif;
      margin: 0;
      background: #f4f4f4;
    }

    /* Navbar */
    nav {
      background-color: #1a73e8;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 30px;
      color: white;
    }

    nav .logo {
      font-size: 24px;
      font-weight: bold;
      text-transform: uppercase;
    }

    nav .nav-links {
      display: flex;
      gap: 20px;
    }

    nav .nav-links a {
      color: white;
      text-decoration: none;
      font-weight: 500;
      padding: 8px 16px;
      border-radius: 4px;
      transition: background 0.3s;
    }

    nav .nav-links a:hover {
      background-color: rgba(255, 255, 255, 0.2);
    }

    header {
      text-align: center;
      padding: 20px 0;
      background-color: #f0f0f0;
    }

    .search-container {
      margin: 20px auto;
      max-width: 600px;
      display: flex;
      gap: 10px;
    }

    .search-container input {
      flex: 1;
      padding: 12px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }

    .search-container button {
      padding: 12px 20px;
      background-color: #1a73e8;
      color: white;
      border: none;
      cursor: pointer;
      border-radius: 4px;
    }

    .search-container button:hover {
      background-color: #1664d2;
    }

    .products-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
      padding: 20px 40px;
    }

    .product-card {
      background-color: white;
      padding: 15px;
      border-radius: 8px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.1);
      text-align: center;
      transition: transform 0.2s;
    }

    .product-card:hover {
      transform: translateY(-5px);
    }

    .product-card img {
      max-width: 100%;
      height: 180px;
      object-fit: cover;
      border-radius: 6px;
    }

    .product-card h3 {
      margin: 10px 0 5px;
      font-size: 18px;
      color: #333;
    }

    .product-card p {
      font-size: 14px;
      color: #666;
      height: 45px;
      overflow: hidden;
    }

    .product-price {
      font-weight: bold;
      color: green;
      margin: 5px 0;
    }

    .btn {
      margin-top: 10px;
      padding: 10px 20px;
      background-color: #2196f3;
      color: white;
      border: none;
      border-radius: 4px;
      text-decoration: none;
      font-size: 14px;
      display: inline-block;
      transition: background 0.3s;
    }

    .btn:hover {
      background-color: #1976d2;
    }
  </style>
</head>
<body>

<!-- NAVIGATION BAR -->
<nav>
  <div class="logo">Welcome</div>
  <div class="nav-links">
    <a href="cart.jsp">🛒 Cart</a>
    <a href="logout.jsp">Logout</a>
  </div>
</nav>

<header>
  <h1>Browse Products</h1>
</header>

<div class="search-container">
  <input type="text" id="searchInput" placeholder="Search for products...">
  <button onclick="searchProducts()">Search</button>
</div>

<div class="products-grid" id="productsGrid">
<%
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM products");

        while (rs.next()) {
            int id = rs.getInt("id");
            String name = rs.getString("name");
            double price = rs.getDouble("price");
            String desc = rs.getString("description");

            Blob imageBlob = rs.getBlob("image");
            String base64Image = "";
            if (imageBlob != null) {
                byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                base64Image = Base64.getEncoder().encodeToString(imageBytes);
            }
%>
  <div class="product-card" data-name="<%= name.toLowerCase() %>">
    <% if (!base64Image.isEmpty()) { %>
      <img src="data:image/jpeg;base64,<%= base64Image %>" alt="<%= name %>" />
    <% } else { %>
      <img src="https://via.placeholder.com/250x200?text=No+Image" alt="No Image" />
    <% } %>
    <h3><%= name %></h3>
    <p><%= desc %></p>
    <div class="product-price">₹<%= price %></div>
    <a class="btn" href="AddToCart.jsp?product_id=<%= id %>">Add to Cart</a>

  </div>
<%
        }
        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception e) {
%>
  <p style="color:red; text-align:center;">Error: <%= e.getMessage() %></p>
<%
    }
%>
</div>

<script>
  function searchProducts() {
    const query = document.getElementById("searchInput").value.toLowerCase();
    const cards = document.querySelectorAll(".product-card");

    cards.forEach(card => {
      const name = card.getAttribute("data-name");
      card.style.display = name.includes(query) ? "block" : "none";
    });
  }
</script>

</body>
</html>
