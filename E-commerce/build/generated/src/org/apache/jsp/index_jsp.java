package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("\n");
      out.write("<head>\n");
      out.write("  <meta charset=\"UTF-8\" />\n");
      out.write("  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n");
      out.write("  <title>Divya Ecommerce - Flipkart Style</title>\n");
      out.write("  <script src=\"https://cdn.tailwindcss.com\"></script>\n");
      out.write("  <link href=\"https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap\" rel=\"stylesheet\" />\n");
      out.write("  <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css\"\n");
      out.write("    integrity=\"sha512-...\" crossorigin=\"anonymous\" referrerpolicy=\"no-referrer\" />\n");
      out.write("  <style>\n");
      out.write("    body {\n");
      out.write("      font-family: 'Inter', sans-serif;\n");
      out.write("    }\n");
      out.write("  </style>\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("<body class=\"bg-gray-100 text-gray-800 pt-16\">\n");
      out.write("\n");
      out.write("  <!-- Top Bar -->\n");
      out.write("  <div class=\"bg-blue-900 text-white text-base py-3 px-6 flex justify-end space-x-8 fixed top-0 w-full z-50 shadow-md\">\n");
      out.write("    <a href=\"login.jsp\" class=\"flex items-center space-x-2 hover:underline\">\n");
      out.write("      <i class=\"fas fa-sign-in-alt text-lg\"></i><span>Login</span>\n");
      out.write("    </a>\n");
      out.write("    <a href=\"register.jsp\" class=\"flex items-center space-x-2 hover:underline\">\n");
      out.write("      <i class=\"fas fa-user-plus text-lg\"></i><span>Register</span>\n");
      out.write("    </a>\n");
      out.write("    <a href=\"Admin.jsp\" class=\"flex items-center space-x-2 hover:underline\">\n");
      out.write("      <i class=\"fas fa-user-shield text-lg\"></i><span>Admin</span>\n");
      out.write("    </a>\n");
      out.write("  </div>\n");
      out.write("\n");
      out.write("  <!-- Navbar -->\n");
      out.write("  <nav class=\"bg-white shadow sticky top-16 z-40\">\n");
      out.write("    <div class=\"container mx-auto px-4 py-4 flex justify-between items-center\">\n");
      out.write("      <!-- Align \"Divya Ecommerce\" to the left -->\n");
      out.write("      <h1 class=\"text-2xl font-bold text-blue-600\">Divya-Ecommerce</h1>\n");
      out.write("\n");
      out.write("      <!-- Menu Button for mobile view -->\n");
      out.write("      <button id=\"menuBtn\" class=\"md:hidden text-2xl focus:outline-none\">?</button>\n");
      out.write("\n");
      out.write("      <!-- Search Bar for larger screens -->\n");
      out.write("      \n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Dropdown Menu for Mobile -->\n");
      out.write("    <div id=\"mobileMenu\" class=\"md:hidden hidden bg-white border-t px-4 pb-4\">\n");
      out.write("      <input id=\"searchInputMobile\" type=\"text\" placeholder=\"Search...\"\n");
      out.write("        class=\"w-full border border-gray-300 rounded px-4 py-2 mb-2\" />\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Login</a>\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Register</a>\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Orders</a>\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Wishlist</a>\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Cart</a>\n");
      out.write("      <a href=\"#\" class=\"block py-2 text-gray-700 hover:text-blue-600\">Help</a>\n");
      out.write("    </div>\n");
      out.write("  </nav>\n");
      out.write("\n");
      out.write("  <!-- Hero Banner -->\n");
      out.write("  <section class=\"bg-cover bg-center h-80 flex items-center justify-center\"\n");
      out.write("    style=\"background-image: url('https://source.unsplash.com/featured/?ecommerce,promo');\">\n");
      out.write("    <div class=\"bg-black bg-opacity-50 text-white text-center p-10 rounded\">\n");
      out.write("      <h2 class=\"text-3xl font-bold mb-2\">Mega Sale is Live!</h2>\n");
      out.write("      <p class=\"mb-4\">Get up to 60% off on top brands</p>\n");
      out.write("      <a href=\"#products\" class=\"bg-yellow-400 px-6 py-2 rounded text-black font-semibold\">Shop Now</a>\n");
      out.write("    </div>\n");
      out.write("  </section>\n");
      out.write("\n");
      out.write("  <!-- Categories -->\n");
      out.write("  <section class=\"py-8 px-4 container mx-auto\">\n");
      out.write("    <h2 class=\"text-xl font-bold mb-4\">Shop by </h2>\n");
      out.write("    <div class=\"grid grid-cols-4 gap-4 md:grid-cols-8 text-center\">\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/laptop.png\" class=\"mx-auto\" /><p>Electronics</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/t-shirt.png\" class=\"mx-auto\" /><p>Fashion</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/shopping-basket.png\" class=\"mx-auto\" /><p>Grocery</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/sofa.png\" class=\"mx-auto\" /><p>Furniture</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/book.png\" class=\"mx-auto\" /><p>Books</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/camera.png\" class=\"mx-auto\" /><p>Appliances</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/basketball.png\" class=\"mx-auto\" /><p>Sports</p></div>\n");
      out.write("      <div><img src=\"https://img.icons8.com/color/96/000000/baby.png\" class=\"mx-auto\" /><p>Baby Care</p></div>\n");
      out.write("    </div>\n");
      out.write("  </section>\n");
      out.write("\n");
      out.write("  <!-- Product Section -->\n");
      out.write("  <section id=\"products\" class=\"py-12 px-6 container mx-auto\">\n");
      out.write("    <h2 class=\"text-2xl font-bold mb-6\">Deals of the Day</h2>\n");
      out.write("    <div id=\"productGrid\" class=\"grid grid-cols-2 md:grid-cols-4 gap-6\">\n");
      out.write("\n");
      out.write("      <div class=\"product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform\" data-name=\"Wireless Headphones\">\n");
      out.write("        <div class=\"h-48 w-full overflow-hidden\">\n");
      out.write("          <img src=\"img/hd.jpg\" class=\"w-full h-full object-cover object-center\">\n");
      out.write("        </div>\n");
      out.write("        <div class=\"p-4\">\n");
      out.write("          <h3 class=\"font-semibold\">Wireless Headphones</h3>\n");
      out.write("          <p class=\"text-blue-600 font-bold\">Rs 6,799</p>\n");
      out.write("          <button onclick=\"window.location.href='register.jsp'\" class=\"mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500\">Add to Cart</button>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("\n");
      out.write("      <div class=\"product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform\" data-name=\"Smartphone\">\n");
      out.write("        <div class=\"h-48 w-full overflow-hidden\">\n");
      out.write("          <img src=\"img/smartphone.jpg\" class=\"w-full h-full object-cover object-center\">\n");
      out.write("        </div>\n");
      out.write("        <div class=\"p-4\">\n");
      out.write("          <h3 class=\"font-semibold\">Smartphone</h3>\n");
      out.write("          <p class=\"text-blue-600 font-bold\">Rs 37,499</p>\n");
      out.write("          <button onclick=\"window.location.href='register.jsp'\" class=\"mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500\">Add to Cart</button>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("\n");
      out.write("      <div class=\"product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform\" data-name=\"Smartwatch\">\n");
      out.write("        <div class=\"h-48 w-full overflow-hidden\">\n");
      out.write("          <img src=\"img/watch.jpg\" class=\"w-full h-full object-cover object-center\">\n");
      out.write("        </div>\n");
      out.write("        <div class=\"p-4\">\n");
      out.write("          <h3 class=\"font-semibold\">Smartwatch</h3>\n");
      out.write("          <p class=\"text-blue-600 font-bold\">Rs 10,999</p>\n");
      out.write("          <button onclick=\"window.location.href='register.jsp'\" class=\"mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500\">Add to Cart</button>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("\n");
      out.write("      <div class=\"product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform\" data-name=\"Laptop\">\n");
      out.write("        <div class=\"h-48 w-full overflow-hidden\">\n");
      out.write("          <img src=\"img/laptop.jpg\" class=\"w-full h-full object-cover object-center\">\n");
      out.write("        </div>\n");
      out.write("        <div class=\"p-4\">\n");
      out.write("          <h3 class=\"font-semibold\">Laptop</h3>\n");
      out.write("          <p class=\"text-blue-600 font-bold\">Rs 59,999</p>\n");
      out.write("          <button onclick=\"window.location.href='register.jsp'\" class=\"mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500\">Add to Cart</button>\n");
      out.write("        </div>\n");
      out.write("      </div>\n");
      out.write("\n");
      out.write("    </div>\n");
      out.write("  </section>\n");
      out.write("\n");
      out.write("  <!-- Footer -->\n");
      out.write("  <footer class=\"bg-white border-t mt-12 py-6 text-center text-sm text-gray-500\">\n");
      out.write("    <div class=\"container mx-auto px-4\">\n");
      out.write("      <p>&copy; 2025 Divya-Ecommerce. All rights reserved.</p>\n");
      out.write("      <div class=\"mt-4 flex justify-center space-x-6\">\n");
      out.write("        <a href=\"https://www.facebook.com\" target=\"_blank\" class=\"text-blue-600 hover:text-blue-800 text-xl\">\n");
      out.write("          <i class=\"fab fa-facebook\"></i>\n");
      out.write("        </a>\n");
      out.write("        <a href=\"https://www.twitter.com\" target=\"_blank\" class=\"text-blue-400 hover:text-blue-600 text-xl\">\n");
      out.write("          <i class=\"fab fa-twitter\"></i>\n");
      out.write("        </a>\n");
      out.write("        <a href=\"https://www.instagram.com\" target=\"_blank\" class=\"text-pink-500 hover:text-pink-700 text-xl\">\n");
      out.write("          <i class=\"fab fa-instagram\"></i>\n");
      out.write("        </a>\n");
      out.write("        <a href=\"https://www.linkedin.com\" target=\"_blank\" class=\"text-blue-700 hover:text-blue-900 text-xl\">\n");
      out.write("          <i class=\"fab fa-linkedin\"></i>\n");
      out.write("        </a>\n");
      out.write("        <a href=\"https://www.youtube.com\" target=\"_blank\" class=\"text-red-600 hover:text-red-800 text-xl\">\n");
      out.write("          <i class=\"fab fa-youtube\"></i>\n");
      out.write("        </a>\n");
      out.write("      </div>\n");
      out.write("    </div>\n");
      out.write("  </footer>\n");
      out.write("\n");
      out.write("  <!-- Scripts -->\n");
      out.write("  <script>\n");
      out.write("    document.getElementById(\"menuBtn\").addEventListener(\"click\", () => {\n");
      out.write("      const menu = document.getElementById(\"mobileMenu\");\n");
      out.write("      menu.classList.toggle(\"hidden\");\n");
      out.write("    });\n");
      out.write("  </script>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
