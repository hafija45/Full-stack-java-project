<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <style>
        /* General Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #74ebd5, #9face6);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-container {
            background-color: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 380px;
            text-align: center;
        }

        .login-container h1 {
            font-size: 28px;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        /* Label Adjustments */
        label {
            font-size: 16px;
            color: #333;
            font-weight: 500;
            text-align: left;
            display: block;
            margin-bottom: 8px;
            margin-left: 10px;
        }

        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 14px;
            margin: 12px 0;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            background-color: #f9f9f9;
            transition: 0.3s;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #4caf50;
            background-color: #e8f5e9;
            outline: none;
        }

        button[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #4caf50;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button[type="submit"]:hover {
            background-color: #388e3c;
        }

        .error-message {
            color: red;
            font-size: 14px;
            margin-top: 15px;
        }

        .extra-link {
            margin-top: 20px;
            font-size: 14px;
            color: #555;
        }

        .extra-link a {
            color: #4caf50;
            text-decoration: none;
            font-weight: bold;
        }

        .extra-link a:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

    <div class="login-container">
        <h1>Login</h1>

        <form name="loginForm" action="Login" method="POST" onsubmit="return validateForm()">
            <label for="username">Username:</label>
            <input type="text" name="username" id="username" required><br>

            <label for="password">Password:</label>
            <input type="password" name="password" id="password" required><br>

            <button type="submit">Login</button>
        </form>

        <div class="error-message" id="error-message">
            <!-- Error message will be displayed here if login fails -->
        </div>

        <div class="extra-link">
            <p>Don't have an account? <a href="register.jsp">Register here</a></p>
        </div>
    </div>

    <script>
        // JavaScript function to validate the form
        function validateForm() {
            var username = document.getElementById("username").value;
            var password = document.getElementById("password").value;
            var errorMessage = document.getElementById("error-message");

            if (username === "" || password === "") {
                errorMessage.textContent = "Username and Password must be filled out.";
                return false;
            }
            return true;
        }

        // Function to show error message when login fails (this could be linked to a server-side error)
        function showError(message) {
            var errorMessage = document.getElementById("error-message");
            errorMessage.textContent = message;
        }

        // Example: Uncomment this line to simulate a failed login
        // showError("Invalid username or password.");
    </script>

</body>
</html>
