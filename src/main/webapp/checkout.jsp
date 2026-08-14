<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.util.List" %>
<%@ page import="model.CartItem" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Checkout</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
        rel="stylesheet">

    <link
        rel="preconnect"
        href="https://fonts.googleapis.com">

    <link
        rel="preconnect"
        href="https://fonts.gstatic.com"
        crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400..800;1,400..800&display=swap"
        rel="stylesheet">


    <style>

        body {
            background: #f8f9fa;
            font-family: "EB Garamond", serif;
            font-optical-sizing: auto;
            font-style: normal;
        }

        header {
            background: rgb(237,156,4);
            color: white;
            padding: 18px;
        }

        .btn-warning {
            background-color: rgb(237,156,4);
            border: none;
        }

        .btn-warning:hover {
            background-color: #d68f00;
        }

        .summary-card {
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .nav-tabs .nav-link.active {
            font-weight: bold;
            color: rgb(237,156,4);
        }

        .upi-icons img {
            height: 40px;
            width: auto;
            cursor: pointer;
        }

    </style>

</head>


<body>


<!-- =========================================================
     HEADER
========================================================= -->

<header class="d-flex justify-content-between align-items-center">

    <h2 class="mb-0">
        Checkout
    </h2>

    <a
        href="cart.jsp"
        class="btn btn-dark btn-sm">

        <i class="bi bi-cart"></i>

        Back to Cart

    </a>

</header>


<div class="container py-4">

    <div class="row g-4">


        <!-- =================================================
             ORDER SUMMARY
        ================================================== -->

        <div class="col-md-7">

            <div class="card summary-card p-4">

                <h4 class="mb-3">
                    Order Summary
                </h4>


                <table class="table">

                    <thead class="table-light">

                        <tr>

                            <th>Book</th>

                            <th>Price</th>

                            <th>Qty</th>

                            <th>Subtotal</th>

                        </tr>

                    </thead>


                    <tbody>

<%

    double total = 0;

    String bookIdParam =
        request.getParameter("bookId");


    // =========================================================
    // BUY NOW
    // =========================================================

    if (bookIdParam != null) {

        try {

            int bookId =
                Integer.parseInt(bookIdParam);


            String sql =
                "SELECT * FROM books WHERE book_id=?";


            try (
                Connection con =
                    DBConnection.getConnection();

                PreparedStatement ps =
                    con.prepareStatement(sql)
            ) {

                ps.setInt(1, bookId);


                try (
                    ResultSet rs =
                        ps.executeQuery()
                ) {

                    if (rs.next()) {

                        String title =
                            rs.getString("title");

                        double price =
                            rs.getDouble("price");

                        total = price;

%>


                        <tr>

                            <td>
                                <%= title %>
                            </td>

                            <td>
                                ₹<%= String.format(
                                    "%.2f",
                                    price
                                ) %>
                            </td>

                            <td>
                                1
                            </td>

                            <td>
                                ₹<%= String.format(
                                    "%.2f",
                                    price
                                ) %>
                            </td>

                        </tr>


<%

                    }
                }
            }


        } catch (Exception e) {

            out.print(
                "<tr>" +
                "<td colspan='4' class='text-danger'>" +
                "Error loading book" +
                "</td>" +
                "</tr>"
            );
        }


    // =========================================================
    // CART CHECKOUT
    // =========================================================

    } else {

        @SuppressWarnings("unchecked")
        List<CartItem> cart =
            (List<CartItem>)
                session.getAttribute("cart");


        if (cart != null && !cart.isEmpty()) {


            for (CartItem item : cart) {

                double subtotal =
                    item.getPrice()
                    * item.getQuantity();

                total += subtotal;

%>


                <tr>

                    <td>
                        <%= item.getTitle() %>
                    </td>

                    <td>
                        ₹<%= String.format(
                            "%.2f",
                            item.getPrice()
                        ) %>
                    </td>

                    <td>
                        <%= item.getQuantity() %>
                    </td>

                    <td>
                        ₹<%= String.format(
                            "%.2f",
                            subtotal
                        ) %>
                    </td>

                </tr>


<%

            }


        } else {

%>


            <tr>

                <td colspan="4">

                    Your cart is empty.

                </td>

            </tr>


<%

        }
    }

%>


                    </tbody>

                </table>


                <h5 class="text-end">

                    Total:
                    ₹<%= String.format(
                        "%.2f",
                        total
                    ) %>

                </h5>

            </div>

        </div>


        <!-- =================================================
             PAYMENT FORM
        ================================================== -->

        <div class="col-md-5">

            <div class="card summary-card p-4">

                <h4 class="mb-3">
                    Billing & Payment
                </h4>


                <form
                    action="OrderServlet"
                    method="post">


                    <!-- Customer Information -->

                    <div class="mb-3">

                        <label class="form-label">
                            Full Name
                        </label>

                        <input
                            type="text"
                            name="fullname"
                            class="form-control"
                            required>

                    </div>


                    <div class="mb-3">

                        <label class="form-label">
                            Email
                        </label>

                        <input
                            type="email"
                            name="email"
                            class="form-control"
                            required>

                    </div>


                    <div class="mb-3">

                        <label class="form-label">
                            Contact
                        </label>

                        <input
                            type="text"
                            name="contact"
                            class="form-control"
                            maxlength="20"
                            required>

                    </div>


                    <div class="mb-3">

                        <label class="form-label">
                            Address
                        </label>

                        <textarea
                            name="address"
                            class="form-control"
                            rows="2"
                            required></textarea>

                    </div>


                    <!-- =================================================
                         PAYMENT TABS
                    ================================================== -->

                    <ul
                        class="nav nav-tabs mb-3"
                        id="paymentTab"
                        role="tablist">


                        <!-- COD -->

                        <li
                            class="nav-item"
                            role="presentation">

                            <button
                                class="nav-link active"
                                id="cod-tab"
                                data-bs-toggle="tab"
                                data-bs-target="#cod"
                                type="button"
                                role="tab">

                                Cash on Delivery

                            </button>

                        </li>


                        <!-- UPI -->

                        <li
                            class="nav-item"
                            role="presentation">

                            <button
                                class="nav-link"
                                id="upi-tab"
                                data-bs-toggle="tab"
                                data-bs-target="#upi"
                                type="button"
                                role="tab">

                                UPI Apps

                            </button>

                        </li>


                        <!-- CARD -->

                        <li
                            class="nav-item"
                            role="presentation">

                            <button
                                class="nav-link"
                                id="card-tab"
                                data-bs-toggle="tab"
                                data-bs-target="#card"
                                type="button"
                                role="tab">

                                Card Payment

                            </button>

                        </li>

                    </ul>


                    <div
                        class="tab-content"
                        id="paymentTabContent">


                        <!-- COD -->

                        <div
                            class="tab-pane fade show active"
                            id="cod"
                            role="tabpanel">

                            <input
                                type="radio"
                                name="payment"
                                value="Cash on Delivery"
                                checked>

                            Pay on delivery

                        </div>


                        <!-- UPI -->

                        <div
                            class="tab-pane fade"
                            id="upi"
                            role="tabpanel">

                            <p class="mb-2">
                                Choose your UPI app:
                            </p>


                            <div
                                class="d-flex gap-3 upi-icons">


                                <label>

                                    <input
                                        type="radio"
                                        name="payment"
                                        value="UPI - GPay"
                                        required>

                                    <img
                                        src="https://img.icons8.com/color/48/google-pay.png">

                                </label>


                                <label>

                                    <input
                                        type="radio"
                                        name="payment"
                                        value="UPI - PhonePe">

                                    <img
                                        src="https://img.icons8.com/color/48/phone-pe.png">

                                </label>


                                <label>

                                    <input
                                        type="radio"
                                        name="payment"
                                        value="UPI - Paytm">

                                    <img
                                        src="https://img.icons8.com/color/48/paytm.png">

                                </label>

                            </div>


                            <div class="mt-3">

                                <label class="form-label">
                                    UPI ID
                                </label>

                                <input
                                    type="text"
                                    name="upiId"
                                    class="form-control"
                                    placeholder="example@upi">

                            </div>

                        </div>


                        <!-- CARD -->

                        <div
                            class="tab-pane fade"
                            id="card"
                            role="tabpanel">


                            <div class="mb-3">

                                <label class="form-label">
                                    Card Number
                                </label>

                                <input
                                    type="text"
                                    name="cardNumber"
                                    class="form-control"
                                    maxlength="16">

                            </div>


                            <div class="row">


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Expiry
                                    </label>

                                    <input
                                        type="text"
                                        name="expiry"
                                        class="form-control"
                                        placeholder="MM/YY">

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        CVV
                                    </label>

                                    <input
                                        type="password"
                                        name="cvv"
                                        class="form-control"
                                        maxlength="3">

                                </div>

                            </div>


                            <p class="small text-muted">

                                Special discounts available on selected
                                bank credit cards.

                            </p>


                            <input
                                type="radio"
                                name="payment"
                                value="Card Payment">

                            Pay with Card

                        </div>

                    </div>


                    <!-- TOTAL -->

                    <input
                        type="hidden"
                        name="total"
                        value="<%= total %>">


                    <!-- PLACE ORDER -->

                    <button
                        type="submit"
                        class="btn btn-warning w-100 mt-3">

                        Place Order

                    </button>


                </form>

            </div>

        </div>

    </div>

</div>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>


</body>

</html>