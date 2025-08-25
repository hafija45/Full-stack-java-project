<%@ page import="java.sql.*" %>
<%
    String pidStr = request.getParameter("product_id");
    if (pidStr != null) {
        try {
            int productId = Integer.parseInt(pidStr);

            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");

            // Check if product already in cart
            PreparedStatement checkStmt = conn.prepareStatement("SELECT * FROM cart WHERE product_id = ?");
            checkStmt.setInt(1, productId);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // If exists, increment quantity
                PreparedStatement updateStmt = conn.prepareStatement("UPDATE cart SET quantity = quantity + 1 WHERE product_id = ?");
                updateStmt.setInt(1, productId);
                updateStmt.executeUpdate();
                updateStmt.close();
            } else {
                // Insert new
                PreparedStatement insertStmt = conn.prepareStatement("INSERT INTO cart (product_id, quantity) VALUES (?, 1)");
                insertStmt.setInt(1, productId);
                insertStmt.executeUpdate();
                insertStmt.close();
            }

            rs.close();
            checkStmt.close();
            conn.close();

            response.sendRedirect("cart.jsp");

        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        response.sendRedirect("products.jsp");
    }
%>
