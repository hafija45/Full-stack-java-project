oo<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Product</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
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
        form {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            margin: auto;
        }

        label {
            font-size: 16px;
            color: #34495e;
            margin-bottom: 8px;
            display: inline-block;
        }

        input[type="text"],
        input[type="number"],
        textarea,
        input[type="file"] {
            width: 100%;
            padding: 12px;
            margin: 8px 0 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #3498db;
            color: white;
            font-size: 16px;
            border: none;
            padding: 15px;
            width: 100%;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }

        .input-group {
            position: relative;
        }

        .input-group input,
        .input-group textarea {
            padding-left: 30px;
        }

        .input-group i {
            position: absolute;
            top: 50%;
            left: 10px;
            transform: translateY(-50%);
            color: #7f8c8d;
        }

        .file-label {
            color: #2c3e50;
        }

        .file-icon {
            color: #e67e22;
        }

        textarea {
            resize: vertical;
            min-height: 150px;
        }

    </style>
</head>
<body>

    <form action="AddSer" method="post" enctype="multipart/form-data">
        <h2>Add New Product</h2>

        <!-- Product Name -->
        <div class="input-group">
            <label for="name">Product Name:</label>
            <i class="fa fa-cube"></i>
            <input type="text" id="name" name="name" placeholder="Enter Product Name" required>
        </div>

        <!-- Product Price -->
        <div class="input-group">
            <label for="price">Price:</label>
            <i class="fa fa-dollar-sign"></i>
            <input type="number" id="price" name="price" placeholder="Enter Price" step="0.01" required>
        </div>

        <!-- Product Description -->
        <div class="input-group">
            <label for="description">Description:</label>
            <i class="fa fa-pencil-alt"></i>
            <textarea id="description" name="description" placeholder="Enter Product Description" required></textarea>
        </div>

        <!-- Product Image -->
        <div class="input-group">
            <label for="image" class="file-label">Upload Image:</label>
            <i class="fa fa-upload file-icon"></i>
            <input type="file" id="image" name="image" accept="image/*" required>
        </div>

        <!-- Submit Button -->
        <input type="submit" value="Add Product">
    </form>

</body>
</html>
