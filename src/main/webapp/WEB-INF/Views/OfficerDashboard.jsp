<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Officer Dashboard</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: linear-gradient(to right, #dae2f8, #d6a4a4);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    header {
      background-color: #002b5c;
      color: white;
      padding: 25px;
      text-align: center;
      font-size: 28px;
      letter-spacing: 1px;
      font-weight: bold;
      box-shadow: 0 4px 10px rgba(0,0,0,0.4);
    }

    .dashboard {
      display: flex;
      justify-content: center;
      align-items: center;
      flex-grow: 1;
      flex-wrap: wrap;
      gap: 40px;
      padding: 60px 40px;
    }

    .card {
      background-color: #ffffff;
      padding: 30px 20px;
      width: 260px;
      text-align: center;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0, 0, 0, 0.1);
      transition: all 0.3s ease-in-out;
      position: relative;
    }

    .card:hover {
      transform: translateY(-10px) scale(1.02);
      box-shadow: 0 16px 35px rgba(0, 0, 0, 0.2);
    }

    .card i {
      font-size: 40px;
      color: #002b5c;
      margin-bottom: 15px;
    }

    .card h3 {
      margin-bottom: 18px;
      color: #002b5c;
      font-size: 20px;
    }

    .card a {
      text-decoration: none;
      color: white;
      background-color: #002b5c;
      padding: 10px 22px;
      border-radius: 8px;
      display: inline-block;
      font-weight: 500;
      transition: background 0.3s;
    }

    .card a:hover {
      background-color: #004b99;
    }

    footer {
      text-align: center;
      padding: 14px;
      background-color: #002b5c;
      color: white;
      font-size: 14px;
      letter-spacing: 0.5px;
    }

    @media (max-width: 768px) {
      .dashboard {
        flex-direction: column;
        padding: 20px;
      }

      .card {
        width: 90%;
      }
    }
  </style>
</head>
<body>

  <header>
    Officer Dashboard
  </header>

  <div class="dashboard">

    <div class="card">
      <i class="fas fa-folder-open"></i>
      <h3>View RTI Requests</h3>
      <a href="ViewRTIrequest">View</a>
    </div>

    <div class="card">
      <i class="fas fa-reply"></i>
      <h3>Respond to Requests</h3>
      <a href="RespondRTI">Respond</a>
    </div>

    <div class="card">
      <i class="fas fa-key"></i>
      <h3>Change Password</h3>
      <a href="ChangePassword">Change</a>
    </div>

  </div>

  <footer>
    &copy; 2025 RTIConnect | Officer Panel | All Rights Reserved
  </footer>

</body>
</html>
