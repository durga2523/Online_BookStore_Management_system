<%@ page import="java.util.*, model.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Your Cart</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap" rel="stylesheet">
  <style>
    body { 
    background: #f8f9fa; 
    font-family: "EB Garamond", serif;
    font-optical-sizing: auto;
    font-weight: <weight>;
    font-style: normal;
  }
    header {
      background: rgb(237,156,4);
      color: white;
      padding: 18px;
    }
    .cart-table th, .cart-table td {
     vertical-align: middle;
      }
    .btn-warning { 
    background-color: rgb(237,156,4); 
    border: none; 
    }
    .btn-warning:hover { 
    background-color: #d68f00; 
    }
  </style>
</head>
<body>

<header class="d-flex justify-content-between align-items-center">
  <h2 class="mb-0">Your Cart</h2>
  <a href="books.jsp" class="btn btn-dark btn-sm">
    <i class="bi bi-arrow-left"></i> Continue Shopping
  </a>
</header>

<div class="container py-4">
  <%
    @SuppressWarnings("unchecked")
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    if (cart == null || cart.isEmpty()) {
  %>
    <div class="alert alert-info text-center">
      Your cart is empty. <a href="books.jsp">Browse books</a>
    </div>
  <%
    } else {
      double total = 0;
  %>
    <table class="table table-bordered cart-table bg-white shadow-sm">
      <thead class="table-light">
        <tr>
          <th>Book</th>
          <th>Price</th>
          <th>Quantity</th>
          <th>Subtotal</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
          for (CartItem item : cart) {
            double subtotal = item.getPrice() * item.getQuantity();
            total += subtotal;
        %>
          <tr>
            <td><%= item.getTitle() %></td>
            <td>₹<%= String.format("%.2f", item.getPrice()) %></td>
            <td><%= item.getQuantity() %></td>
            <td>₹<%= String.format("%.2f", subtotal) %></td>
            <td>
              <form action="CartServlet" method="post" style="display:inline;">
                <input type="hidden" name="action" value="remove">
                <input type="hidden" name="bookId" value="<%= item.getBookId() %>">
                <button type="submit" class="btn btn-sm btn-danger">
                  <i class="bi bi-trash"></i> Remove
                </button>
              </form>
            </td>
          </tr>
        <%
          }
        %>
      </tbody>
    </table>

    <div class="d-flex justify-content-between align-items-center mt-3">
      <form action="CartServlet" method="post">
        <input type="hidden" name="action" value="clear">
        <button type="submit" class="btn btn-outline-danger btn-sm">
          <i class="bi bi-x-circle"></i> Clear Cart
        </button>
      </form>

      <h4>Total: ₹<%= String.format("%.2f", total) %></h4>
    </div>

    <div class="text-end mt-3">
      <a href="checkout.jsp" class="btn btn-warning">
         Proceed to Checkout
      </a>
    </div>
  <%
    }
  %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
