<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
    <style>
        body {
            background-color: #e6e6e6;
            font-family: Arial, sans-serif;
            text-align: center;
        }
        .form-box {
            margin-top: 150px;
        }
        label {
            display: inline-block;
            width: 80px;
            text-align: right;
            margin-right: 10px;
        }
        input {
            width: 300px;
            height: 25px;
            margin: 10px;
        }
        button {
            margin-top: 20px;
            padding: 8px 30px;
            background-color: #3b6db3;
            color: white;
            border: none;
            cursor: pointer;
        }
    </style>
</head>
<body>

<h2>Student Registration</h2>

<div class="form-box">
    <form action="register" method="post">
        <div>
            <label>Name:</label>
            <input type="text" name="name" required>
        </div>
        <div>
            <label>Email:</label>
            <input type="email" name="email" required>
        </div>
        <div>
            <label>Year:</label>
            <input type="number" name="year" required>
        </div>
        <button type="submit">Register</button>
    </form>
</div>

</body>
</html>