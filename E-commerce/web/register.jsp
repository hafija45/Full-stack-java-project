<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Dental Clinic</title>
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
            color: #333;
        }

        .register-container {
            background-color: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 420px;
            text-align: center;
        }

        .register-container h2 {
            color: #2c3e50;
            margin-bottom: 25px;
            font-size: 24px;
        }

        .register-container input {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1em;
            background-color: #f9f9f9;
            transition: 0.3s ease;
        }

        .register-container input:focus {
            outline: none;
            border-color: #4caf50;
            background-color: #e8f5e9;
        }

        .register-container button {
            background-color: #4caf50;
            color: white;
            padding: 14px;
            width: 100%;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1.2em;
            transition: 0.3s ease;
        }

        .register-container button:hover {
            background-color: #388e3c;
        }

        .error {
            color: red;
            font-size: 0.9em;
            margin-bottom: 15px;
        }

        .success {
            color: green;
            font-size: 1.1em;
            margin-top: 15px;
        }

        .register-container .extra {
            margin-top: 15px;
            font-size: 0.9em;
            color: #555;
        }

        .register-container .extra a {
            color: #4caf50;
            text-decoration: none;
            font-weight: bold;
        }

        .register-container .extra a:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

    <div class="register-container">
        <h2>Register</h2>

        <!-- Display Success or Error message -->
        <div id="message" class="error">
            <!-- Error or success message will be displayed here after form submission -->
            <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
            <%= request.getAttribute("success") != null ? request.getAttribute("success") : "" %>
        </div>

        <form action="Register" method="POST" onsubmit="return validateForm()">
            <input type="text" id="username" name="username" placeholder="Username" required><br>
            <input type="password" id="password" name="password" placeholder="Password" required><br>
            <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm Password" required><br>
            <input type="text" id="phoneNumber" name="phoneNumber" placeholder="Phone Number" required><br>
            <button type="submit">Register</button>
        </form>

        <div class="success" id="successMessage"></div>

        <div class="extra">
            Already have an account? <a href="login.jsp">Login here</a>
        </div>
    </div>

    <script>
        function validateForm() {
            let username = document.getElementById('username').value;
            let password = document.getElementById('password').value;
            let confirmPassword = document.getElementById('confirmPassword').value;
            let phoneNumber = document.getElementById('phoneNumber').value;

            let message = document.getElementById('message');
            let successMessage = document.getElementById('successMessage');

            // Reset message areas
            message.innerHTML = '';
            successMessage.innerHTML = '';

            // Validate username
            if (username.trim() === '') {
                message.innerHTML = 'Username is required.';
                return false;
            }

            // Validate password length
            if (password.length < 6) {
                message.innerHTML = 'Password must be at least 6 characters long.';
                return false;
            }

            // Check if passwords match
            if (password !== confirmPassword) {
                message.innerHTML = 'Passwords do not match.';
                return false;
            }

            // Validate phone number
            let phonePattern = /^[0-9]{10}$/;  // Assumes 10-digit phone numbers, update this as per your requirement
            if (!phoneNumber.match(phonePattern)) {
                message.innerHTML = 'Please enter a valid phone number.';
                return false;
            }

            // If all validations pass
            successMessage.innerHTML = 'Registration successful!';
            return true;
        }
    </script>

</body>

</html>
