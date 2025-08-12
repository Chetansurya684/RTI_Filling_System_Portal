<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.r3sys.model.rti_requests" %>


<!DOCTYPE html>
<html>
<head>
    <title>Respond to RTI Request</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f0f2f5;
            padding: 20px;
        }

        .form-container {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            width: 500px;
            margin: auto;
            box-shadow: 0px 2px 10px rgba(0,0,0,0.1);
        }

        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        input, select, textarea, button {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            background-color: #28a745;
            color: white;
            border: none;
            cursor: pointer;
        }

        .reject-btn {
            background-color: #dc3545;
        }

        button:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Respond to RTI Request</h2>
    <form action="SendRTIResponse" method="post">
        <input type="hidden" name="rtiId" value="${param.rtiId}" />

        <label>Status:</label>
        <select name="status" required>
            <option value="">Select</option>
            <option value="Approved">Approve</option>
            <option value="Rejected">Reject</option>
        </select>

        <label>Remarks:</label>
        <textarea name="remarks" rows="4" placeholder="Enter response remarks here..." required></textarea>

        <button type="submit">Send Response</button>
    </form>
</div>

</body>
</html>
