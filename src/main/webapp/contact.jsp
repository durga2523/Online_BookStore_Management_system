<%@ page contentType="text/html;charset=UTF-8" %>
<% if (request.getAttribute("successMsg") != null) { %>
  <div class="alert alert-success"><%= request.getAttribute("successMsg") %></div>
<% } else if (request.getAttribute("errorMsg") != null) { %>
  <div class="alert alert-danger"><%= request.getAttribute("errorMsg") %></div>
<% } %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Contact Us - Online Bookstore</title>
  
 
  <link href="https://fonts.googleapis.com/css2?family=Archivo+Black&display=swap" rel="stylesheet" />
  

  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
  <style>
  body{
   font-family: "EB Garamond", serif;
  font-optical-sizing: auto;
  font-weight: <weight>;
  font-style: normal;}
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
    .contact-info h3 {
      color: #4b494a;
      margin-bottom: 20px;
    }
    .contact-info p {
      font-size: 1.1rem;
      color: #6b6063;
    }
    .form-control, .btn-primary {
      border-radius: 30px;
      padding: 15px 20px;
      font-size: 1rem;
    }
    .btn-primary {
      background-color: rgb(237,156,4);
      border: none;
      transition: background-color 0.3s ease;
    }
    .btn-primary:hover {
      background-color: #c47a00;
    }
    #map {
      width: 100%;
      height: 300px;
      border-radius: 20px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
    @media (min-width: 768px) {
      .contact-container {
        display: flex;
        gap: 40px;
      }
      .contact-form, .contact-info, #map {
        flex: 1;
      }
      #map {
        height: 400px;
      }
    }
  </style>
</head>
<body>


  <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
      <a class="navbar-brand" href="<%= request.getContextPath() %>/home.jsp">BookSwape</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
              data-bs-target="#navbarNav" aria-controls="navbarNav" 
              aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
  <li class="nav-item"><a class="nav-link active" href="<%= request.getContextPath() %>/home.jsp">Home</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/books.jsp">Books</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/admin.jsp">Admin</a></li>
  <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/contact.jsp">Contact</a></li>
 
</ul>

      </div>
    </div>
  </nav>



<main class="container py-5">
  <h1 class="mb-4">Contact Us</h1>

  <div class="contact-container">
    <!-- Contact Info -->
    <div class="contact-info mb-4">
      <h3>Get in Touch</h3>
      <p><strong>Phone:</strong> +91 9876543210</p>
      <p><strong>Email:</strong> support@onlinebookstore.com</p>
      <p><strong>Address:</strong> 221B Knowledge Street, Chennai, India</p>
      <p><strong>Working Hours:</strong> Mon - Sat: 9 AM - 8 PM</p>
      <div class="social-links mt-4">
        <a href="#" class="me-3" title="Facebook"><i class="bi bi-facebook fs-3"></i></a>
        <a href="#" class="me-3" title="Instagram"><i class="bi bi-instagram fs-3"></i></a>
        <a href="#" title="Twitter"><i class="bi bi-twitter fs-3"></i></a>
      </div>
    </div>

    <!-- Contact Form -->
    <div class="contact-form mb-4">
      <h3>Send us a message</h3>
     <form id="contactForm" action="contact" method="post" novalidate>
  <div class="mb-3">
    <input type="text" class="form-control" name="name" placeholder="Your Name" required />
    <div class="invalid-feedback">Please enter your name</div>
  </div>
  <div class="mb-3">
    <input type="email" class="form-control" name="email" placeholder="Your Email" required />
    <div class="invalid-feedback">Please enter a valid email</div>
  </div>
  <div class="mb-3">
    <textarea class="form-control" name="message" rows="4" placeholder="Your Message" required></textarea>
    <div class="invalid-feedback">Please write a message</div>
  </div>
  <button type="submit" class="btn btn-primary w-100">Send Message</button>
</form>

    </div>
  </div>

</main>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Form validation
  const form = document.getElementById('contactForm');
  form.addEventListener('submit', function(event) {
    event.preventDefault();
    if (!form.checkValidity()) {
      form.classList.add('was-validated');
      return;
    }
    alert('Thank you for contacting Online Bookstore! We will get back to you soon.');
    form.reset();
    form.classList.remove('was-validated');
  });
</script>
</body>
</html>
