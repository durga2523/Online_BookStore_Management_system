<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Reset Password</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
  <style>
     body {
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background: url('<%=request.getContextPath()%>/images/loginbackground.jpg') no-repeat center center fixed;
      background-size: cover;
      margin: 0;
      font-family: "EB Garamond", serif;
      font-optical-sizing: auto;
      font-weight: <weight>;
      font-style: normal;
    }
    .card {
      width: 400px;
      border-radius: 15px;
      box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
      background-color: rgba(255, 255, 255, 0.496);
      padding: 2rem;
    }
    .btn-custom { 
    background-color:#3e3d3f; 
    color:white; 
    border-radius:25px; 
    }
    .btn-custom:hover { 
    background-color:#222122; 
    color:white;
    }
    .back-text{
    text-decoration: none;
        color: black;
        font-weight: bold;
    }
    .back-text:hover{
        text-decoration: underline;
    }
    
  </style>
</head>
<body>
  <div class="card p-4">
    <h3 class="text-center mb-3">Reset Password</h3>
    <form action="ResetPasswordServlet" method="post">
      <input type="hidden" name="email" value="<%= request.getParameter("email") %>">
      <div class="mb-3">
        <input type="password" name="newPassword" class="form-control" placeholder="New Password" required>
      </div>
      <div class="mb-3">
        <input type="password" name="confirmPassword" class="form-control" placeholder="Confirm Password" required>
      </div>
      <button type="submit" class="btn btn-custom w-100">Update Password</button>
    </form>
    <p class="text-center mt-3"><a href="login.jsp" class="back-text">Back to Login</a></p>
  </div>

  <% String msg = request.getParameter("msg");
     if (msg != null) { %>
     <script>alert("<%= msg %>");</script>
  <% } %>
</body>
</html>
