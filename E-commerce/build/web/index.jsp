<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Divya Ecommerce - Flipkart Style</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
    integrity="sha512-..." crossorigin="anonymous" referrerpolicy="no-referrer" />
  <style>
    body {
      font-family: 'Inter', sans-serif;
    }
  </style>
</head>

<body class="bg-gray-100 text-gray-800 pt-16">

  <!-- Top Bar -->
  <div class="bg-blue-900 text-white text-base py-3 px-6 flex justify-end space-x-8 fixed top-0 w-full z-50 shadow-md">
    <a href="login.jsp" class="flex items-center space-x-2 hover:underline">
      <i class="fas fa-sign-in-alt text-lg"></i><span>Login</span>
    </a>
    <a href="register.jsp" class="flex items-center space-x-2 hover:underline">
      <i class="fas fa-user-plus text-lg"></i><span>Register</span>
    </a>
    <a href="Admin.jsp" class="flex items-center space-x-2 hover:underline">
      <i class="fas fa-user-shield text-lg"></i><span>Admin</span>
    </a>
  </div>

  <!-- Navbar -->
  <nav class="bg-white shadow sticky top-16 z-40">
    <div class="container mx-auto px-4 py-4 flex justify-between items-center">
      <!-- Align "Divya Ecommerce" to the left -->
      <h1 class="text-2xl font-bold text-blue-600">Divya-Ecommerce</h1>

      <!-- Menu Button for mobile view -->
      <button id="menuBtn" class="md:hidden text-2xl focus:outline-none">?</button>

      <!-- Search Bar for larger screens -->
      
    </div>

    <!-- Dropdown Menu for Mobile -->
    <div id="mobileMenu" class="md:hidden hidden bg-white border-t px-4 pb-4">
      <input id="searchInputMobile" type="text" placeholder="Search..."
        class="w-full border border-gray-300 rounded px-4 py-2 mb-2" />
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Login</a>
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Register</a>
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Orders</a>
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Wishlist</a>
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Cart</a>
      <a href="#" class="block py-2 text-gray-700 hover:text-blue-600">Help</a>
    </div>
  </nav>

  <!-- Hero Banner -->
  <section class="bg-cover bg-center h-80 flex items-center justify-center"
    style="background-image: url('https://source.unsplash.com/featured/?ecommerce,promo');">
    <div class="bg-black bg-opacity-50 text-white text-center p-10 rounded">
      <h2 class="text-3xl font-bold mb-2">Mega Sale is Live!</h2>
      <p class="mb-4">Get up to 60% off on top brands</p>
      <a href="#products" class="bg-yellow-400 px-6 py-2 rounded text-black font-semibold">Shop Now</a>
    </div>
  </section>

  <!-- Categories -->
  <section class="py-8 px-4 container mx-auto">
    <h2 class="text-xl font-bold mb-4">Shop by </h2>
    <div class="grid grid-cols-4 gap-4 md:grid-cols-8 text-center">
      <div><img src="https://img.icons8.com/color/96/000000/laptop.png" class="mx-auto" /><p>Electronics</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/t-shirt.png" class="mx-auto" /><p>Fashion</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/shopping-basket.png" class="mx-auto" /><p>Grocery</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/sofa.png" class="mx-auto" /><p>Furniture</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/book.png" class="mx-auto" /><p>Books</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/camera.png" class="mx-auto" /><p>Appliances</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/basketball.png" class="mx-auto" /><p>Sports</p></div>
      <div><img src="https://img.icons8.com/color/96/000000/baby.png" class="mx-auto" /><p>Baby Care</p></div>
    </div>
  </section>

  <!-- Product Section -->
  <section id="products" class="py-12 px-6 container mx-auto">
    <h2 class="text-2xl font-bold mb-6">Deals of the Day</h2>
    <div id="productGrid" class="grid grid-cols-2 md:grid-cols-4 gap-6">

      <div class="product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform" data-name="Wireless Headphones">
        <div class="h-48 w-full overflow-hidden">
          <img src="img/hd.jpg" class="w-full h-full object-cover object-center">
        </div>
        <div class="p-4">
          <h3 class="font-semibold">Wireless Headphones</h3>
          <p class="text-blue-600 font-bold">Rs 6,799</p>
          <button onclick="window.location.href='register.jsp'" class="mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500">Add to Cart</button>
        </div>
      </div>

      <div class="product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform" data-name="Smartphone">
        <div class="h-48 w-full overflow-hidden">
          <img src="img/smartphone.jpg" class="w-full h-full object-cover object-center">
        </div>
        <div class="p-4">
          <h3 class="font-semibold">Smartphone</h3>
          <p class="text-blue-600 font-bold">Rs 37,499</p>
          <button onclick="window.location.href='register.jsp'" class="mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500">Add to Cart</button>
        </div>
      </div>

      <div class="product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform" data-name="Smartwatch">
        <div class="h-48 w-full overflow-hidden">
          <img src="img/watch.jpg" class="w-full h-full object-cover object-center">
        </div>
        <div class="p-4">
          <h3 class="font-semibold">Smartwatch</h3>
          <p class="text-blue-600 font-bold">Rs 10,999</p>
          <button onclick="window.location.href='register.jsp'" class="mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500">Add to Cart</button>
        </div>
      </div>

      <div class="product bg-white rounded-xl shadow-md overflow-hidden hover:scale-105 transition-transform" data-name="Laptop">
        <div class="h-48 w-full overflow-hidden">
          <img src="img/laptop.jpg" class="w-full h-full object-cover object-center">
        </div>
        <div class="p-4">
          <h3 class="font-semibold">Laptop</h3>
          <p class="text-blue-600 font-bold">Rs 59,999</p>
          <button onclick="window.location.href='register.jsp'" class="mt-2 w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-500">Add to Cart</button>
        </div>
      </div>

    </div>
  </section>

  <!-- Footer -->
  <footer class="bg-white border-t mt-12 py-6 text-center text-sm text-gray-500">
    <div class="container mx-auto px-4">
      <p>&copy; 2025 Divya-Ecommerce. All rights reserved.</p>
      <div class="mt-4 flex justify-center space-x-6">
        <a href="https://www.facebook.com" target="_blank" class="text-blue-600 hover:text-blue-800 text-xl">
          <i class="fab fa-facebook"></i>
        </a>
        <a href="https://www.twitter.com" target="_blank" class="text-blue-400 hover:text-blue-600 text-xl">
          <i class="fab fa-twitter"></i>
        </a>
        <a href="https://www.instagram.com" target="_blank" class="text-pink-500 hover:text-pink-700 text-xl">
          <i class="fab fa-instagram"></i>
        </a>
        <a href="https://www.linkedin.com" target="_blank" class="text-blue-700 hover:text-blue-900 text-xl">
          <i class="fab fa-linkedin"></i>
        </a>
        <a href="https://www.youtube.com" target="_blank" class="text-red-600 hover:text-red-800 text-xl">
          <i class="fab fa-youtube"></i>
        </a>
      </div>
    </div>
  </footer>

  <!-- Scripts -->
  <script>
    document.getElementById("menuBtn").addEventListener("click", () => {
      const menu = document.getElementById("mobileMenu");
      menu.classList.toggle("hidden");
    });
  </script>

</body>

</html>
