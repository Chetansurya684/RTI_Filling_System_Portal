<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Citizen Dashboard - RTI Portal</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

  <!-- Icons (Font Awesome) -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" integrity="sha512-..." crossorigin="anonymous" referrerpolicy="no-referrer" />

  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
    }

    body {
      display: flex;
      min-height: 100vh;
      background: linear-gradient(to right, #e3f2fd, #fce4ec);
    }

    /* Sidebar */
    .sidebar {
      width: 250px;
      background: #2c3e50;
      color: white;
      padding-top: 40px;
      position: fixed;
      height: 100vh;
      box-shadow: 3px 0 10px rgba(0, 0, 0, 0.2);
    }

    .sidebar h2 {
      text-align: center;
      font-size: 24px;
      margin-bottom: 30px;
      color: #1abc9c;
    }

    .sidebar ul {
      list-style: none;
      padding: 0;
    }

    .sidebar ul li {
      padding: 15px 20px;
      transition: 0.3s;
    }

    .sidebar ul li:hover {
      background: #1abc9c;
    }

    .sidebar ul li a {
      text-decoration: none;
      color: white;
      font-weight: 500;
      display: flex;
      align-items: center;
    }

    .sidebar ul li a i {
      margin-right: 10px;
    }

    /* Main content */
    .main-content {
      margin-left: 250px;
      padding: 40px 30px;
      flex: 1;
    }

    .main-content h1 {
      font-size: 32px;
      color: #2c3e50;
      margin-bottom: 10px;
    }

    .main-content .message {
      font-size: 18px;
      color: #555;
      margin-bottom: 25px;
      font-style: italic;
    }

    .cards {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 25px;
      margin-top: 30px;
    }

    .card {
      background: white;
      padding: 25px;
      border-radius: 15px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      cursor: pointer;
      text-align: center;
    }

    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    }

    .card i {
      font-size: 40px;
      margin-bottom: 15px;
      color: #1abc9c;
    }

    .card h3 {
      font-size: 20px;
      margin-bottom: 10px;
    }

    .card p {
      font-size: 14px;
      color: #666;
    }

    @media (max-width: 768px) {
      .sidebar {
        display: none;
      }

      .main-content {
        margin-left: 0;
      }
    }
  </style>
</head>
<body>

  <!-- Sidebar -->
  <div class="sidebar">
    <h2>Citizen Panel</h2>
    <ul>
      <li><a href="AddRTIrequest"><i class="fas fa-plus-circle"></i> Add RTI Request</a></li>
      <li><a href="ViewRTIrequest"><i class="fas fa-eye"></i> View RTI Requests</a></li>
      <li><a href="viewResponses.jsp"><i class="fas fa-envelope-open-text"></i> View Responses</a></li>
      <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
    </ul>
  </div>

  <!-- Main Content -->
  <div class="main-content">
    <h1>Welcome, Citizen</h1>
    <div class="message">
      "Be the change you wish to see in society. Use your Right to Information to bring transparency and accountability!"
    </div>
<br>

    <div class="cards">
      <div class="card" onclick="location.href='AddRTIrequest';">
        <i class="fas fa-file-alt"></i>
        <h3>Submit RTI</h3>
        <p>Send your RTI application to any department securely.</p>
      </div>

      <div class="card" onclick="location.href='ViewRTIrequest';">
        <i class="fas fa-folder-open"></i>
        <h3>Track Submissions</h3>
        <p>View your RTI history, statuses, and submitted details.</p>
      </div>

      <div class="card" onclick="location.href='viewResponses.jsp';">
        <i class="fas fa-comments"></i>
        <h3>Officer Responses</h3>
        <p>Check whether your request has been approved or rejected.</p>
      </div>

      <div class="card" onclick="location.href='index';">
        <i class="fas fa-lock"></i>
        <h3>Secure Logout</h3>
        <p>Ensure your session ends safely.</p>
      </div>
    </div>
  </div>

</body>
</html>
