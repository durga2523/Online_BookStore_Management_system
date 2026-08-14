<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Login - Online Bookstore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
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
      background-color: rgba(255, 255, 255, 0.9);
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
    .signup-container { 
      text-decoration: none;
      color: black; 
      font-weight: bold;
    }
    .signup-container:hover { 
      text-decoration: underline;
    }
    .form-check-label { 
      color: black; 
    }
    .forgot-link { 
      color: black; 
      font-size: 14px; 
      text-decoration: none; 
    }
    .forgot-link:hover { 
      text-decoration: underline; 
      color: black; 
    }
  </style>
</head>
<body>
  <div class="card p-4">
    <h3 class="text-center mb-3">Login</h3>
    <form action="login" method="post"> <!-- mapped to LoginServlet -->
      <div class="mb-3">
        <input type="email" name="email" class="form-control" placeholder="Email Address" required>
      </div>
     <div class="mb-3 position-relative">
  <input type="password" name="password" class="form-control" id="password" placeholder="Password" required>
  <span style="position:absolute; right:15px; top:10px; cursor:pointer; color:#888;" onclick="togglePassword()">
    <i id="toggleIcon" class="bi bi-eye-fill"></i>
  </span>
</div>

<script>
  function togglePassword() {
    var pw = document.getElementById("password");
    var icon = document.getElementById("toggleIcon");

    if (pw.type === "password") {
      pw.type = "text";
      icon.classList.remove("bi-eye-fill");
      icon.classList.add("bi-eye-slash-fill");
    } else {
      pw.type = "password";
      icon.classList.remove("bi-eye-slash-fill");
      icon.classList.add("bi-eye-fill");
    }
  }
</script>


      <div class="d-flex justify-content-between align-items-center mb-3">
        <div class="form-check">
          <input type="checkbox" class="form-check-input" name="remember" id="remember">
          <label class="form-check-label" for="remember">Remember Me</label>
        </div>
        <a href="forgot-password.jsp" class="forgot-link">Forgot Password?</a>
      </div>
      <button type="submit" class="btn btn-custom w-100">Login</button>
    </form>
    <p class="text-center mt-3">Don’t have an account? 
      <a href="register.jsp" class="signup-container">Sign Up</a>
    </p>
  </div>

  <!-- Messages from servlet -->
  <%
    String error = request.getParameter("error");
    String success = request.getParameter("success");

    if ("notfound".equals(error)) {
  %>
    <script>alert("Email not found. Please register first.");</script>
  <%
    } else if ("wrongpass".equals(error)) {
  %>
    <script>alert("Incorrect password. Please try again.");</script>
  <%
    } else if ("exception".equals(error)) {
  %>
    <script>alert("Something went wrong. Please try again.");</script>
  <%
    }

    if ("logout".equals(success)) {
  %>
    <script>alert("You have logged out successfully.");</script>
  <%
    }
  %>

</body>
</html>
