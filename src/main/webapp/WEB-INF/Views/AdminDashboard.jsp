<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>RTI Admin Dashboard</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
  <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
  <style>
    * {
      margin: 0;
      padding: 0;
      font-family: 'Roboto', sans-serif;
      box-sizing: border-box;
    }

    body {
      background-color: #f2f2f2;
      color: #333;
    }

    header {
      background: linear-gradient(to right, #ff9933, #ffffff, #138808);
      padding: 20px 0;
      text-align: center;
      border-bottom: 4px solid #444;
    }

    header h1 {
      font-size: 2.2rem;
      font-weight: 700;
      color: #000;
    }

    .sub-header {
      font-size: 1rem;
      margin-top: 5px;
      color: #444;
    }

    .dashboard {
      max-width: 700px;
      margin: 40px auto;
      display: flex;
      flex-direction: column;
      gap: 20px;
      padding: 0 20px;
    }

    .card {
      display: flex;
      align-items: center;
      gap: 20px;
      background: #fff;
      padding: 25px;
      border-left: 6px solid #138808;
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      transition: 0.3s ease;
      cursor: pointer;
    }

    .card:hover {
      background-color: #f7f7f7;
      transform: scale(1.01);
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
    }

    .card i {
      font-size: 2.2rem;
      color: #ff9933;
      min-width: 40px;
    }

    .card h3 {
      font-size: 1.3rem;
      color: #1a1a1a;
    }

    .footer-link {
      text-align: center;
      margin: 30px 0;
    }

    .footer-link a {
      background: #1e3a5f;
      color: #fff;
      text-decoration: none;
      padding: 12px 25px;
      border-radius: 4px;
      font-weight: bold;
      transition: background 0.3s ease;
    }

    .footer-link a:hover {
      background: #16304b;
    }
  </style>
</head>
<body>

  <header>
    <h1>RTI Admin Dashboard</h1>
    <div class="sub-header">Government of India – Right to Information Portal</div>
  </header>

  <section class="dashboard">
    <div class="card" onclick="location.href='AddOfficer'">
      <i class="fas fa-user-plus"></i>
      <h3>Add Officer</h3>
    </div>

    <div class="card" onclick="location.href='ViewAllOfficers'">
      <i class="fas fa-users"></i>
      <h3>View Officers</h3>
    </div>

    <div class="card" onclick="location.href='DeleteOfficer'">
      <i class="fas fa-user-times"></i>
      <h3>Delete Officer</h3>
    </div>

    <div class="card" onclick="location.href='ViewCitizens'">
      <i class="fas fa-user"></i>
      <h3>View Citizens</h3>
    </div>

    <div class="card" onclick="location.href='ViewRTIrequest'">
      <i class="fas fa-file-alt"></i>
      <h3>View RTI Requests</h3>
    </div>

    <div class="card" onclick="location.href='ViewResponses'">
      <i class="fas fa-reply"></i>
      <h3>View RTI Responses</h3>
    </div>
  </section>

  <div class="footer-link">
    <a href="index"> Back to Login</a>
  </div>

</body>
</html>
