<%@ page import="java.sql.*" %>
<%
    String pidStr = request.getParameter("product_id");

    if (pidStr != null) {
        try {
            int productId = Integer.parseInt(pidStr);

            Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3307/ecommerce", "root", "password");

            PreparedStatement stmt = conn.prepareStatement("DELETE FROM cart WHERE product_id = ?");
            stmt.setInt(1, productId);
            stmt.executeUpdate();

            stmt.close();
            conn.close();

            response.sendRedirect("cart.jsp");
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        }
    } else {
        response.sendRedirect("cart.jsp");
    }
%>
