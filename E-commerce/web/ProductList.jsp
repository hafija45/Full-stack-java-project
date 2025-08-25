<%@ page import="java.sql.*" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Product List</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f9f9;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 14px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #2c3e50;
            color: white;
            font-size: 16px;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        img {
            height: 80px;
            width: auto;
            object-fit: contain;
            border-radius: 5px;
        }

        .delete-btn {
            background-color: #e74c3c;
            border: none;
            color: white;
            padding: 8px 12px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
        }

        .delete-btn:hover {
            background-color: #c0392b;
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
    </style>
</head>
<body>

<h2>Product List</h2>

<!-- Back Button -->


<table>
    <tr>
        <th>ID</th>
        <th>Product</th>
        <th>Price (₹)</th>
        <th>Description</th>
        <th>Image</th>
        <th>Action</th>
    </tr>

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
    <tr>
        <td><%= id %></td>
        <td><%= name %></td>
        <td>₹ <%= price %></td>
        <td><%= desc %></td>
        <td>
            <% if (!base64Image.isEmpty()) { %>
                <img src="data:image/jpeg;base64,<%= base64Image %>" alt="Product Image">
            <% } else { %>
                <img src="https://via.placeholder.com/80?text=No+Image" alt="No Image">
            <% } %>
        </td>
        <td>
            <form method="post" action="DeleteProductServlet" onsubmit="return confirm('Are you sure you want to delete this product?');">
                <input type="hidden" name="id" value="<%= id %>">
                <button type="submit" class="delete-btn">Delete</button>
            </form>
        </td>
    </tr>
    <%
            }
            rs.close();
            stmt.close();
            conn.close();
        } catch (Exception e) {
            out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
        }
    %>
<a href="AdminDash.jsp" class="back-btn">← Back to Dashboard</a>

</table>

</body>
</html>
