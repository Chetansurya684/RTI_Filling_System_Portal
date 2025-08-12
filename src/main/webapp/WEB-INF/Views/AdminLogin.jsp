<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Government Admin Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Mukta:wght@700&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    html, body {
      height: 100%;
    }

    body {
      background: linear-gradient(135deg, #0a2647, #144272);
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .login-box {
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid rgba(255, 255, 255, 0.15);
      padding: 40px 35px;
      border-radius: 15px;
      box-shadow: 0 0 25px rgba(0,0,0,0.3);
      max-width: 420px;
      width: 100%;
      backdrop-filter: blur(10px);
      position: relative;
    }

    .login-box .emblem {
      width: 80px;
      display: block;
      margin: 0 auto 15px;
      filter: drop-shadow(0 0 4px rgba(255,255,255,0.6));
    }

    .login-box h2 {
      text-align: center;
      font-family: 'Mukta', sans-serif;
      color: #ffffff;
      font-size: 26px;
      margin-bottom: 10px;
      text-shadow: 1px 1px 3px rgba(0,0,0,0.4);
    }

    .login-box p {
      text-align: center;
      font-size: 14px;
      color: #dddddd;
      margin-bottom: 20px;
      font-style: italic;
    }

    .login-box input[type="text"],
    .login-box input[type="password"] {
      width: 100%;
      padding: 12px 14px;
      margin: 12px 0;
      border-radius: 8px;
      border: 1px solid rgba(200,200,200,0.3);
      background-color: rgba(255,255,255,0.1);
      color: #ffffff;
      font-size: 14px;
      transition: 0.3s ease;
    }

    .login-box input::placeholder {
      color: #ccc;
    }

    .login-box input:focus {
      outline: none;
      border-color: #00cfff;
      box-shadow: 0 0 8px rgba(0, 188, 212, 0.4);
    }

    .login-box input[type="submit"] {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 8px;
      background: linear-gradient(to right, #00b4d8, #0077b6);
      color: #fff;
      font-weight: bold;
      cursor: pointer;
      margin-top: 15px;
      transition: background 0.4s ease;
    }

    .login-box input[type="submit"]:hover {
      background: linear-gradient(to right, #0096c7, #023e8a);
    }

    .back-link {
      display: block;
      text-align: center;
      margin-top: 18px;
      font-size: 14px;
      color: #ccc;
      text-decoration: none;
      transition: 0.3s;
    }

    .back-link:hover {
      color: #ffffff;
      text-decoration: underline;
    }

    footer {
      position: absolute;
      bottom: 15px;
      width: 100%;
      text-align: center;
      color: #aaa;
      font-size: 12px;
    }

    @media (max-width: 480px) {
      .login-box {
        padding: 30px 20px;
      }
    }
  </style>
</head>
<body>
  <div class="login-box">
    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Emblem_of_India.svg/1200px-Emblem_of_India.svg.png" alt="National Emblem" class="emblem">
    <h2>Admin Login - RTI Connect</h2>
    <p>Authorized Government Access Only</p>
    <form action="AdminLoginForm" method="post">
      <input type="text" name="email" placeholder="Enter Username" required>
      <input type="password" name="password" placeholder="Enter Password" required>
      <input type="submit" value="Login">
    </form>
    <a href="index" class="back-link">Back to Main Portal</a>
  </div>

  <footer>© 2025 Government of India | Ministry of Information Services</footer>
</body>
</html>
