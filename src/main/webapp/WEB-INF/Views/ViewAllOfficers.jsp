<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.officer" %>
<!-- Update package if needed -->

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>View Officers - RTI Portal</title>
  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(to right, #1f4037, #99f2c8);
      margin: 0;
      padding: 0;
      display: flex;
      flex-direction: column;
      align-items: center;
      min-height: 100vh;
    }

    h2 {
      color: #fff;
      margin: 40px 0 20px;
    }

    table {
      width: 90%;
      max-width: 1000px;
      border-collapse: collapse;
      background: #fff;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    th, td {
      padding: 14px 20px;
      text-align: left;
    }

    th {
      background-color: #3e8e7e;
      color: white;
    }

    tr:nth-child(even) {
      background-color: #f2f2f2;
    }

    tr:hover {
      background-color: #e0f7fa;
      transition: 0.3s ease;
    }

    .back-button {
      margin-top: 30px;
      padding: 10px 20px;
      background: #3e8e7e;
      color: #fff;
      text-decoration: none;
      font-weight: bold;
      border-radius: 8px;
      transition: background 0.3s ease;
    }

    .back-button:hover {
      background: #2c6d5a;
    }
  </style>
</head>
<body>

  <h2>Registered Officers</h2>

  <table>
    <thead>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Department</th>
        <th>Contact</th>
      </tr>
    </thead>
    <tbody>
    <%
      List<officer> AllOfficer = (List<officer>) request.getAttribute("officerList");
      if (AllOfficer != null && !AllOfficer.isEmpty()) {
          for (officer o : AllOfficer) {
    %>
        <tr>
          <td><%= o.getOffId() %></td>
          <td><%= o.getOffname() %></td>
          <td><%= o.getOffemail() %></td>
          <td><%= o.getOffdepartment() %></td>
          <td><%= o.getOffcontact() %></td>
        </tr>
    <%
          }
      } else {
    %>
        <tr>
          <td colspan="5" style="text-align:center; color:red;">No officers found.</td>
        </tr>
    <%
      }
    %>
    </tbody>
  </table>

  <a class="back-button" href="AdminDashboard.jsp">← Back to Dashboard</a>

</body>
</html>
