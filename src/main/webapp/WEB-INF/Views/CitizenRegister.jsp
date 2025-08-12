<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Register Citizen - RTI Portal</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    body {
      font-family: 'Segoe UI', sans-serif;
      background: #f4f7f9;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      background: #fff;
      padding: 30px 40px;
      border-radius: 12px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
      width: 100%;
      max-width: 500px;
    }

    h2 {
      text-align: center;
      color: #2c3e50;
      margin-bottom: 25px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      color: #34495e;
    }

    input[type="text"],
    input[type="email"],
    input[type="password"],
    input[type="tel"],
    input[type="date"] {
      width: 100%;
      padding: 10px 12px;
      margin-bottom: 20px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 15px;
    }

    button {
      width: 100%;
      background-color: #1abc9c;
      color: white;
      padding: 12px;
      font-size: 16px;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: background 0.3s;
    }

    button:hover {
      background-color: #16a085;
    }

    .back-link {
      margin-top: 15px;
      display: block;
      text-align: center;
      color: #2980b9;
      text-decoration: none;
    }

    .back-link:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>

  <div class="container">
    <h2>Citizen Registration</h2>

    <form action="submitCitizenRegister" method="post">
  <label for="citiName">Full Name</label>
  <input type="text" id="citiName" name="citiName" required>

  <label for="citiemail">Email ID</label>
  <input type="text" id="citiemail" name="citiemail" required>

  <label for="citiaadharNumber">Aadhar Number</label>
  <input type="text" id="citiaadharNumber" name="citiaadharNumber" pattern="[0-9]{12}" required>

  <label for="citiaddress">Address</label>
  <input type="text" id="citiaddress" name="citiaddress" required>

  <label for="citipassword">Password</label>
  <input type="password" id="citipassword" name="citipassword" required>

  <button type="submit">Register</button>
</form>

    <a href="CitizenLogin" class="back-link">← Back to Login</a>
  </div>

</body>
</html>
