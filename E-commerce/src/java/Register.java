import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Register extends HttpServlet {
    // JDBC database credentials
    private static final String DB_URL = "jdbc:mysql://localhost:3307/ecommerce";  // Replace with your database URL
    private static final String DB_USER = "root";  // Replace with your MySQL username
    private static final String DB_PASSWORD = "password";  // Replace with your MySQL password

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form data
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phoneNumber = request.getParameter("phoneNumber");

        // Validation: Check if passwords match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        // Prepare SQL insert statement
        String sql = "INSERT INTO reg (username, password, phone_number) VALUES (?, ?, ?)";

        // Set the content type of the response
        response.setContentType("text/html");

        // Get the PrintWriter object to send output to the client
        PrintWriter out = response.getWriter();

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.jdbc.Driver");

            // Establish connection to the database
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // Prepare statement to insert user data
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);  // You should ideally hash the password before storing
            ps.setString(3, phoneNumber);

            // Execute the insert statement
            int result = ps.executeUpdate();

            if (result > 0) {
                // Registration successful, redirect to index.jsp
                response.sendRedirect("login.jsp");
            } else {
                // Registration failed
                request.setAttribute("error", "Registration failed. Please try again.");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            // Close resources
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
