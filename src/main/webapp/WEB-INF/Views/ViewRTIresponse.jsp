<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.r3sys.model.responses" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Responses</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #eef2f3, #8e9eab);
            margin: 0;
            padding: 0;
        }
        h1 {
            text-align: center;
            margin-top: 30px;
            color: #333;
        }
        table {
            width: 90%;
            margin: 30px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .back-button {
            display: block;
            width: fit-content;
            margin: 20px auto;
            padding: 10px 20px;
            background-color: #2ecc71;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }
        .back-button:hover {
            background-color: #27ae60;
        }
    </style>
</head>
<body>
    <h1>Responses From Officers</h1>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Aadhaar No</th>
            <th>Address</th>
        </tr>
        <%
        List<citizen> list = (List<citizen>) request.getAttribute("citizenList");

            if (list != null && !list.isEmpty()) {
                for (citizen c : list) {
        %>
        <tr>
            <td><%= c.getCitiId() %></td>
            <td><%= c.getCitiName() %></td>
            <td><%= c.getCitiemail() %></td>
            <td><%= c.getCitiaadharNumber() %></td>
            <td><%= c.getCitiaddress() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="5">No citizens found.</td>
        </tr>
        <%
            }
        %>
    </table>

    <a href="AdminDashboard.jsp" class="back-button">Back to Dashboard</a>
</body>
</html>
