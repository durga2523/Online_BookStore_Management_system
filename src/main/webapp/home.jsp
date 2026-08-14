<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>BookSwap-Home</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
  <style>
    
   body {
  background: url("<%= request.getContextPath() %>/images/books-background.jpg") center/cover no-repeat;
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  font-family: "EB Garamond", serif;
  font-optical-sizing: auto;
  font-weight: <weight>;
  font-style: normal;
}
 .navbar{
      padding:20px;
    }
  .navbar-dark .navbar-nav .nav-link {
  color: #ffffff;
  font-weight: normal;
  transition: font-weight 0.2s;
}

.navbar-dark .navbar-nav .nav-link:hover {
  color: #ffffff;
  font-weight: bold;
}
    .hero {
      color: rgb(255, 255, 255);
      font-weight: bold;
      padding: 100px 20px;
      text-align: center;
      flex: 1; 
    }
    .hero h1 {
      font-size: 4rem;
    }
     .hero h1,p{
       text-shadow: 3px 3px 3px black;
    }
    .book-card {
      transition: transform 0.2s;
    }
    .book-card:hover {
      transform: scale(1.05);
    }
    .btn {
        background-color: rgb(237, 156, 4);
    }
    .btn:hover {
        background-color: rgb(255, 180, 40);
        color: #343a40;
    }
    
    footer {
      background-color: #343a40;
      color: white;
      padding: 20px 0;
      text-align: center;
      margin-top: auto; 
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
      <a class="navbar-brand" href="<%= request.getContextPath() %>/home.jsp">BookSwap</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
              data-bs-target="#navbarNav" aria-controls="navbarNav" 
              aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
  <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/home.jsp">Home</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/books.jsp">Catalog</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/admin.jsp">Admin</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/contact.jsp">Contact</a></li>

 

  <% 
     String username = (String) session.getAttribute("username");
     if (username != null) { 
  %>
       <li class="nav-item">
         <a class="nav-link btn btn-warning btn-sm text-dark" href="<%= request.getContextPath() %>/logout.jsp">Logout</a>
       </li>
       <li class="nav-item">
         <span class="nav-link text-white">Hi, <%= username %></span>
       </li>
  <% } else { %>
       <li class="nav-item">
         <a class="nav-link btn btn-warning btn-sm text-dark" href="<%= request.getContextPath() %>/login.jsp">Login</a>
       </li>
  <% } %>
</ul>

      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <h1>Welcome to BookSwap Hub</h1>
    <p>Cheap and Best Original Books, Because Stories Shouldn’t Be Expensive.</p>
    <a href="<%= request.getContextPath() %>/books.jsp" class="btn btn-lg">Browse Books</a>
  </section>

  <!-- Footer -->
  <footer>
<p>&copy; 2025 BookSwap | Built for Book Lovers, by Book Lovers</p>

  </footer>

  
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
