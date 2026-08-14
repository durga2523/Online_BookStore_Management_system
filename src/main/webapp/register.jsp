<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Sign Up - Online Bookstore</title>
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
      background-color: rgba(255, 255, 255, 0.85);
      padding: 2rem;
    }
    .btn-custom {
      background-color: #3e3d3f;
      color: white;
      border-radius: 25px;
    }
    .btn-custom:hover {
      background-color: #222122;
      color: white;
    }
    .login-container {
      text-decoration: none;
      color: black;
      font-weight: bold;
    }
    .login-container:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="card p-4">
    <h3 class="text-center mb-3">Create Account</h3>

    <% String error = (String) request.getAttribute("error"); 
       if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
    <% } %>

    <form action="register" method="post">
      <div class="mb-3">
        <input type="text" name="name" class="form-control" placeholder="Full Name" required>
      </div>
      <div class="mb-3">
        <input type="email" name="email" class="form-control" placeholder="Email" required>
      </div>
      <div class="mb-3">
        <input type="password" name="password" class="form-control" placeholder="Password" required minlength="6">
      </div>
      <button type="submit" class="btn btn-custom w-100">Sign Up</button>
    </form>

    <p class="text-center mt-3">
      Already have an account? 
      <a href="login.jsp" class="login-container">Login</a>
    </p>
  </div>
</body>
</html>
