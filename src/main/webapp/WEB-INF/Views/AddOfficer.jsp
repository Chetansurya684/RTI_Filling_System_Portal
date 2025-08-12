<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Police Officer - Nari Suraksha</title>
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
      animation: backgroundMove 15s infinite alternate;
    }

    @keyframes backgroundMove {
      0% {
        background-position: 0% 50%;
      }
      100% {
        background-position: 100% 50%;
      }
    }

    .form-box {
      background: rgba(255, 255, 255, 0.1);
      padding: 40px;
      border-radius: 16px;
      box-shadow: 0 0 25px rgba(255, 255, 255, 0.2);
      backdrop-filter: blur(14px);
      width: 100%;
      max-width: 400px;
      position: relative;
      color: #fff;
      animation: fadeInUp 1s ease-in-out;
    }

    @keyframes fadeInUp {
      from {
        opacity: 0;
        transform: translateY(20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .form-box h2 {
      margin-bottom: 30px;
      font-size: 26px;
      color: #00e3aa;
    }

    .form-group {
      position: relative;
      margin-bottom: 25px;
    }

    .form-group input {
      width: 100%;
      padding: 12px 12px 12px 0;
      border: none;
      border-bottom: 2px solid #00e3aa;
      background: transparent;
      color: #fff;
      font-size: 16px;
    }

    .form-group label {
      position: absolute;
      top: 12px;
      left: 0;
      color: #aaa;
      font-size: 14px;
      pointer-events: none;
      transition: 0.3s ease all;
    }

    .form-group input:focus {
      outline: none;
      border-color: #ff6ec4;
    }

    .form-group input:focus + label,
    .form-group input:not(:placeholder-shown) + label {
      top: -12px;
      font-size: 12px;
      color: #ff6ec4;
    }

    .form-box button {
      width: 100%;
      padding: 12px;
      background: linear-gradient(to right, #ff6ec4, #7873f5);
      border: none;
      border-radius: 8px;
      font-size: 16px;
      color: #fff;
      font-weight: bold;
      cursor: pointer;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .form-box button:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 15px rgba(255, 110, 196, 0.5);
    }

    .form-box a {
      display: block;
      margin-top: 20px;
      color: #00e3aa;
      text-align: center;
      text-decoration: none;
      transition: color 0.3s ease;
    }

    .form-box a:hover {
      color: #ffffff;
    }

  </style>
</head>
<body>

  <form class="form-box" action="submitAddOfficer" method="POST">
    <h2>Add Officer</h2>

    <div class="form-group">
      <input type="text" name="offname" id="offname" required placeholder=" " />
      <label for="offname">Officer Name</label>
    </div>

    <div class="form-group">
      <input type="email" name="offemail" id="offemail" required placeholder=" " />
      <label for="offemail">Officer Email</label>
    </div>

    <div class="form-group">
      <input type="text" name="offdepartment" id="offdepartment" required placeholder=" " />
      <label for="offdepartment">Department</label>
    </div>

    <div class="form-group">
      <input type="text" name="offcontact" id="offcontact" required placeholder=" " />
      <label for="offcontact">Phone Number</label>
    </div>

    <button type="submit">Add Officer</button>
    <a href="AdminDashboard.jsp">← Back to Dashboard</a>
  </form>

</body>
</html>
