<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Citizen Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      background: linear-gradient(to right, #667eea, #764ba2);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .login-box {
      background: #fff;
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
      width: 100%;
      max-width: 400px;
    }

    .login-box h2 {
      text-align: center;
      margin-bottom: 30px;
      color: #333;
    }

    .login-box input[type="text"],
    .login-box input[type="password"] {
      width: 100%;
      padding: 12px 15px;
      margin: 10px 0;
      border: 1px solid #ccc;
      border-radius: 8px;
      transition: 0.3s ease;
    }

    .login-box input:focus {
      border-color: #667eea;
      outline: none;
      box-shadow: 0 0 5px rgba(102, 126, 234, 0.5);
    }

    .button-group {
      display: flex;
      justify-content: space-between;
      gap: 10px;
      margin-top: 10px;
    }

    .login-box input[type="submit"],
    .register-btn {
      flex: 1;
      background-color: #667eea;
      color: white;
      padding: 12px;
      border: none;
      border-radius: 8px;
      font-weight: bold;
      cursor: pointer;
      transition: background 0.3s ease;
      text-align: center;
      text-decoration: none;
      display: inline-block;
    }

    .login-box input[type="submit"]:hover,
    .register-btn:hover {
      background-color: #5a67d8;
    }

    .back-link {
      display: block;
      text-align: center;
      margin-top: 20px;
      color: #555;
      text-decoration: none;
      font-size: 14px;
    }

    .back-link:hover {
      text-decoration: underline;
      color: #333;
    }
  </style>
</head>
<body>
  <div class="login-box">
    <h2>Citizen Login</h2>
    <form action="CitizenLoginForm" method="post">
      <input type="text" name="citiemail" placeholder="Enter Username" required>
      <input type="password" name="citipassword" placeholder="Enter Password" required>
      
      <div class="button-group">
        <input type="submit" value="Login">
        <a href="CitizenRegister" class="register-btn">Register</a>
      </div>
    </form>
    <a href="index" class="back-link">← Back to Login Portal</a>
  </div>
</body>
</html>
