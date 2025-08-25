// replace with your actual package name

import java.io.*;
import java.nio.file.Paths;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddSer")
@MultipartConfig(maxFileSize = 16177215) // limit file size to ~16MB
public class AddSer extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String description = request.getParameter("description");

        InputStream imageStream = null;
        try {
            Part imagePart = request.getPart("image");
            if (imagePart != null && imagePart.getSize() > 0) {
                imageStream = imagePart.getInputStream();
            }
        } catch (Exception e) {
            out.println("Error retrieving image: " + e.getMessage());
            return;
        }

        try {
            // Load JDBC driver
            Class.forName("com.mysql.jdbc.Driver");

            // Connect to database
            Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3307/ecommerce", "root", "password");

            // SQL insert statement
            String sql = "INSERT INTO products (name, price, description, image) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setDouble(2, Double.parseDouble(priceStr));
            stmt.setString(3, description);

            if (imageStream != null) {
                stmt.setBlob(4, imageStream);
            } else {
                stmt.setNull(4, Types.BLOB);
            }

            int row = stmt.executeUpdate();
            if (row > 0) {
                response.sendRedirect("ProductList.jsp");
            } else {
                out.println("<h3>Failed to add product.</h3>");
            }

            stmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error adding product: " + e.getMessage() + "</h3>");
        }
    }
}
