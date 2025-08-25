<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>

    <!-- Link to Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        /* Global Styles */
        body {
            font-family: 'Helvetica Neue', sans-serif;
            background: linear-gradient(135deg, #6a4c9c, #9b59b6); /* Dark to Light Purple gradient */
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: white;
        }

        /* Login container */
        .login-container {
            background-color: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 380px;
            text-align: center;
        }

        .login-container h1 {
            font-size: 26px;
            margin-bottom: 20px;
            color: #333;
            font-weight: bold;
        }

        /* Label styling */
        label {
            font-size: 14px;
            color: #333;
            margin-bottom: 6px;
            display: block;
            text-align: left;
        }

        /* Input fields */
        .input-container {
            position: relative;
            margin-bottom: 20px;
        }

        .input-container i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 14px 14px 14px 40px; /* Adjust padding to accommodate icon */
            border: 2px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
            box-sizing: border-box;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #8e44ad; /* Lavender color on focus */
            box-shadow: 0 0 8px rgba(142, 68, 173, 0.4);
            outline: none;
        }

        /* Submit button */
        button[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #8e44ad; /* Purple color */
            color: white;
            font-size: 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        button[type="submit"]:hover {
            background-color: #9b59b6; /* Lighter purple on hover */
            transform: translateY(-2px);
        }

        button[type="submit"]:active {
            background-color: #6a4c9c; /* Darker purple on active */
            transform: translateY(0);
        }

        /* Error message */
        .error-message {
            color: #fff;
            background-color: #e74c3c;
            padding: 10px;
            margin-top: 15px;
            border-radius: 8px;
            font-size: 14px;
            display: none; /* Hidden by default */
            text-align: center;
            box-shadow: 0 0 10px rgba(231, 76, 60, 0.5);
            animation: fadeIn 0.5s ease-in-out;
        }

        /* Animation for error messages */
        @keyframes fadeIn {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

        /* Invalid input style */
        .invalid-input {
            border-color: #e74c3c;
            background-color: #f9d0d3;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .login-container {
                padding: 30px;
                max-width: 90%;
            }

            .login-container h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

    <div class="login-container">
        <h1>Admin Login</h1>

        <form name="loginForm" action="Admin" method="POST" onsubmit="return validateForm()">
            
            <!-- Username Field with Icon -->
            <div class="input-container">
                <i class="fas fa-user"></i> <!-- User icon -->
                <label for="username">Username:</label>
                <input type="text" name="username" id="username" required>
            </div>

            <!-- Password Field with Icon -->
            <div class="input-container">
                <i class="fas fa-lock"></i> <!-- Lock icon -->
                <label for="password">Password:</label>
                <input type="password" name="password" id="password" required>
            </div>

            <button type="submit">Login</button>
        </form>

        <div class="error-message" id="error-message">
            <!-- Error message will be displayed here if login fails -->
        </div>
    </div>

    <script>
        // JavaScript function to validate the form
        function validateForm() {
            var username = document.getElementById("username").value;
            var password = document.getElementById("password").value;
            var errorMessage = document.getElementById("error-message");
            var usernameField = document.getElementById("username");
            var passwordField = document.getElementById("password");

            // Reset previous error styles
            usernameField.classList.remove("invalid-input");
            passwordField.classList.remove("invalid-input");
            errorMessage.style.display = "none"; // Hide error message by default

            if (username === "" || password === "") {
                if (username === "") {
                    usernameField.classList.add("invalid-input");
                }
                if (password === "") {
                    passwordField.classList.add("invalid-input");
                }

                errorMessage.textContent = "Both fields are required.";
                errorMessage.style.display = "block"; // Show error message
                return false; // Prevent form submission
            }
            return true;
        }

        // Example: Uncomment this line to simulate a failed login
        // showError("Invalid username or password.");
    </script>

</body>
</html>
