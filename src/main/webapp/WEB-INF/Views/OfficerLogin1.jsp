<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Officer Login | RTI Portal</title>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Roboto', sans-serif;
    }

    body {
      background: linear-gradient(to right, #e0eafc, #cfdef3);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      position: relative;
    }

    .login-container {
      background: #fff;
      padding: 40px 30px;
      border-radius: 12px;
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.2);
      max-width: 420px;
      width: 100%;
      text-align: center;
    }

    .login-container img {
      width: 80px;
      margin-bottom: 15px;
    }

    .login-container h2 {
      margin-bottom: 10px;
      color: #003366;
      font-weight: 700;
    }

    .login-container p {
      font-size: 14px;
      color: #444;
      margin-bottom: 25px;
    }

    .login-container input[type="text"],
    .login-container input[type="password"] {
      width: 100%;
      padding: 12px 14px;
      margin-bottom: 18px;
      border: 1px solid #ccc;
      border-radius: 6px;
      font-size: 15px;
      transition: 0.3s ease;
    }

    .login-container input:focus {
      border-color: #0056b3;
      box-shadow: 0 0 5px rgba(0, 86, 179, 0.4);
      outline: none;
    }

    .login-container input[type="submit"] {
      width: 100%;
      background-color: #003366;
      color: white;
      padding: 12px;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    .login-container input[type="submit"]:hover {
      background-color: #002244;
    }

    .back-link {
      display: block;
      margin-top: 18px;
      font-size: 14px;
      color: #003366;
      text-decoration: none;
    }

    .back-link:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="login-container">
    <img src="https://i.pinimg.com/736x/ec/4d/45/ec4d4524e42b8fa3160ae8a4e52426fd.jpg" alt="National Emblem">
    <h2>Officer Login</h2>
    <p>Login securely to access administrative RTI controls</p>
    <form action="submitOfficerLogin1" method="post">
      <input type="text" name="offemail" placeholder="Officer Email or Username" required>
      <input type="password" name="offpassword" placeholder="Password" required>
      <input type="submit" value="Login">
    </form>
    <a href="index" class="back-link">Back to Main Portal</a>
  </div>
</body>
</html>
