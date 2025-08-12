<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>RTI Connect Portal</title>

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Mukta:wght@600&display=swap" rel="stylesheet">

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
      background: url('https://upload.wikimedia.org/wikipedia/commons/thumb/f/f1/Parliament_House_India.jpg/1920px-Parliament_House_India.jpg') no-repeat center center fixed;
      background-size: cover;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
      position: relative;
    }

    body::before {
      content: "";
      position: absolute;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.5); /* Overlay for visibility */
      z-index: 0;
    }

    /* National Emblem watermark */
    body::after {
      content: "";
      background: url('https://i.pinimg.com/736x/ec/4d/45/ec4d4524e42b8fa3160ae8a4e52426fd.jpg') no-repeat center center;
      background-size: 400px;
      opacity: 0.06;
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      z-index: 0;
    }

    .container {
      background: rgba(255, 255, 255, 0.15);
      padding: 50px 60px;
      border-radius: 25px;
      box-shadow: 0 8px 32px rgba(31, 38, 135, 0.37);
      backdrop-filter: blur(10px);
      border: 1px solid rgba(255, 255, 255, 0.18);
      max-width: 600px;
      width: 90%;
      text-align: center;
      animation: floatCard 4s ease-in-out infinite;
      transform-style: preserve-3d;
      position: relative;
      z-index: 1;
    }

    @keyframes floatCard {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    .flag-centered {
      width: 80px;
      margin: 0 auto 20px;
      transition: transform 0.6s ease, filter 0.6s ease;
      filter: drop-shadow(0px 0px 10px rgba(255, 153, 0, 0.6));
      animation: pulse 3s infinite;
    }

    .flag-centered:hover {
      transform: scale(1.1) rotate(3deg);
      filter: drop-shadow(0px 0px 16px rgba(255, 153, 0, 0.9));
    }

    @keyframes pulse {
      0%, 100% {
        transform: scale(1);
        filter: drop-shadow(0px 0px 10px rgba(255, 153, 0, 0.5));
      }
      50% {
        transform: scale(1.08);
        filter: drop-shadow(0px 0px 15px rgba(255, 153, 0, 0.8));
      }
    }

    h1 {
      font-size: 36px;
      color: #ffffff;
      margin-bottom: 15px;
      text-shadow: 1px 1px 3px rgba(0,0,0,0.3);
    }

    .quote {
      font-size: 18px;
      color: #f0f0f0;
      margin-bottom: 30px;
      font-style: italic;
    }

    .login-links a {
      display: block;
      margin: 15px 0;
      padding: 14px 25px;
      text-decoration: none;
      color: white;
      background: linear-gradient(to right, #1e90ff, #0056b3);
      border-radius: 10px;
      font-weight: 600;
      transition: 0.4s ease;
      box-shadow: 0 6px 15px rgba(0, 123, 255, 0.4);
      position: relative;
      overflow: hidden;
    }

    .login-links a::before {
      content: "";
      position: absolute;
      top: 0; left: -100%;
      width: 100%;
      height: 100%;
      background: rgba(255, 255, 255, 0.2);
      transition: all 0.4s ease;
      transform: skewX(-20deg);
    }

    .login-links a:hover::before {
      left: 100%;
    }

    .login-links a:hover {
      transform: translateY(-3px) scale(1.03);
    }

    footer {
      margin-top: 30px;
      font-size: 13px;
      color: #f0f0f0;
      text-shadow: 1px 1px rgba(0,0,0,0.3);
    }

    @media (max-width: 600px) {
      .container {
        padding: 30px 20px;
      }

      h1 {
        font-size: 28px;
      }

      .quote {
        font-size: 15px;
      }

      .flag-centered {
        width: 60px;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <img class="flag-centered" src="https://upload.wikimedia.org/wikipedia/en/4/41/Flag_of_India.svg" alt="Indian Flag">
    <h1>RTI Connect Portal</h1>
    <p class="quote">"Empowering Citizens Through the Right to Know"</p>

    <div class="login-links">
      <a href="AdminLogin">Admin Login</a>
      <a href="CitizenLogin">Citizen Login</a>
      <a href="OfficerLogin1">Officer Login</a>
    </div>

    <footer>
      © 2025 Government of India | Department of RTI Services
    </footer>
  </div>
</body>
</html>
