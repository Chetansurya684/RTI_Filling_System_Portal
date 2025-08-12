<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Add RTI Request</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
      background: linear-gradient(to right, #dbe6f6, #c5796d);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 2rem;
    }

    .form-container {
      background-color: #fff;
      padding: 3rem 2.5rem;
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
      width: 100%;
      max-width: 600px;
      animation: fadeIn 0.8s ease-in-out;
    }

    .form-container h2 {
      text-align: center;
      color: #333;
      margin-bottom: 2rem;
      font-size: 2rem;
    }

    .form-group {
      margin-bottom: 1.5rem;
    }

    .form-group label {
      display: block;
      margin-bottom: 0.6rem;
      font-weight: bold;
      color: #444;
    }

    .form-group input,
    .form-group textarea,
    .form-group select {
      width: 100%;
      padding: 0.8rem;
      border-radius: 10px;
      border: 1px solid #ccc;
      outline: none;
      font-size: 1rem;
      transition: border-color 0.3s, box-shadow 0.3s;
    }

    .form-group input:focus,
    .form-group textarea:focus,
    .form-group select:focus {
      border-color: #5c6bc0;
      box-shadow: 0 0 5px rgba(92, 107, 192, 0.4);
    }

    .form-group textarea {
      resize: vertical;
      min-height: 120px;
    }

    .submit-btn {
      width: 100%;
      padding: 1rem;
      background: #5c6bc0;
      color: white;
      font-size: 1.1rem;
      font-weight: bold;
      border: none;
      border-radius: 12px;
      cursor: pointer;
      transition: background 0.3s, transform 0.2s;
    }

    .submit-btn:hover {
      background: #3f51b5;
      transform: scale(1.02);
    }

    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(40px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    @media (max-width: 600px) {
      .form-container {
        padding: 2rem 1.5rem;
      }
    }
  </style>
</head>
<body>

  <div class="form-container">
    <h2>Submit RTI Request</h2>
    <form action="SubmitRequestrti" method="post">
    
      <div class="form-group">
        <label for="applicant contact">Applicant Contact</label>
        <input type="text" id="applicantName" name="citicontact" required />
      </div>
      <div class="form-group">
        <label for="Request Date">Date of Requested</label>
        <input type="text" id="RequestDate" name="rtidate" required />
      </div>

      <div class="form-group">
        <label for="department">Select Department</label>
        <select id="department" name="rtidepartment" required>
          <option value="">-- Choose Department --</option>
          <option value="Police">Police</option>
          <option value="Municipal">Municipal</option>
          <option value="Health">Health</option>
          <option value="Education">Education</option>
        </select>
 
      </div>

      <div class="form-group">
        <label for="subject">Subject of RTI</label>
        <input type="text" id="subject" name="rtiSubject" required />
      </div>

      <div class="form-group">
        <label for="description">Request Description</label>
        <textarea id="description" name="rtiDesc" placeholder="Write your query or information needed..." required></textarea>
      </div>

      <button type="submit" class="submit-btn">Submit Request</button>
    </form>
  </div>

</body>
</html>
