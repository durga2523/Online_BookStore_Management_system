<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String orderIdParam = request.getParameter("orderId");

    if (orderIdParam == null) {
        response.sendRedirect("books.jsp");
        return;
    }

    int orderId;

    try {
        orderId = Integer.parseInt(orderIdParam);
    } catch (NumberFormatException e) {
        response.sendRedirect("books.jsp");
        return;
    }

    String fullname = "";
    String email = "";
    String payment = "";
    String address = "";
    String contact = "";

    double total = 0.0;

    Timestamp orderDate = null;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Order Details</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400;500;600;700&display=swap"
        rel="stylesheet">

    <style>

        body {
            background: #f8f9fa;
            font-family: "EB Garamond", serif;
        }

        .card {
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .header {
            background: rgb(237,156,4);
            color: white;
            padding: 18px;
        }

        .book-table th {
            background: #f1f1f1;
        }

        .total-box {
            font-size: 20px;
            font-weight: bold;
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

<!-- HEADER -->

<div class="header">

    <div class="container d-flex justify-content-between align-items-center">

        <h2 class="mb-0">
            Order Details
        </h2>

    </div>

</div>


<div class="container py-5">

<%
    try (
        Connection con = DBConnection.getConnection();

        PreparedStatement psOrder =
            con.prepareStatement(
                "SELECT fullname, email, address, contact, " +
                "payment, total, order_date " +
                "FROM orders " +
                "WHERE order_id=?"
            )
    ) {

        psOrder.setInt(1, orderId);

        try (ResultSet rsOrder =
                 psOrder.executeQuery()) {

            if (!rsOrder.next()) {

                out.println(
                    "<div class='alert alert-danger'>" +
                    "Order not found." +
                    "</div>"
                );

                return;
            }

            fullname =
                rsOrder.getString("fullname");

            email =
                rsOrder.getString("email");

            address =
                rsOrder.getString("address");

            contact =
                rsOrder.getString("contact");

            payment =
                rsOrder.getString("payment");

            total =
                rsOrder.getDouble("total");

            orderDate =
                rsOrder.getTimestamp("order_date");
        }
%>


    <!-- ORDER INFORMATION -->

    <div class="card p-4 mb-4">

        <h4 class="mb-3">
            Order #<%= orderId %>
        </h4>

        <div class="row">

            <div class="col-md-6">

                <p>
                    <strong>Customer:</strong>
                    <%= fullname %>
                </p>

                <p>
                    <strong>Email:</strong>
                    <%= email %>
                </p>

                <p>
                    <strong>Contact:</strong>
                    <%= contact %>
                </p>

            </div>


            <div class="col-md-6">

                <p>
                    <strong>Payment:</strong>
                    <%= payment %>
                </p>

                <p>
                    <strong>Order Date:</strong>
                    <%= orderDate %>
                </p>

            </div>

        </div>


        <p>
            <strong>Delivery Address:</strong>
            <%= address %>
        </p>

    </div>


    <!-- BOOKS -->

    <div class="card p-4">

        <h4 class="mb-3">
            Books Ordered
        </h4>

        <div class="table-responsive">

            <table class="table table-bordered book-table">

                <thead>

                    <tr>

                        <th>#</th>

                        <th>Book</th>

                        <th>Seller</th>

                        <th>Quantity</th>

                        <th>Price</th>

                        <th>Subtotal</th>

                    </tr>

                </thead>

                <tbody>

<%
        String itemSql =
            "SELECT oi.title, oi.price, oi.quantity, " +
            "oi.total, oi.seller_id " +
            "FROM order_items oi " +
            "WHERE oi.order_id=? " +
            "ORDER BY oi.order_item_id";


        try (
            PreparedStatement psItems =
                con.prepareStatement(itemSql)
        ) {

            psItems.setInt(1, orderId);

            try (
                ResultSet rsItems =
                    psItems.executeQuery()
            ) {

                int index = 1;

                while (rsItems.next()) {
%>

                    <tr>

                        <td>
                            <%= index++ %>
                        </td>

                        <td>
                            <strong>
                                <%= rsItems.getString("title") %>
                            </strong>
                        </td>

                        <td>
                            Seller #<%= rsItems.getInt("seller_id") %>
                        </td>

                        <td>
                            <%= rsItems.getInt("quantity") %>
                        </td>

                        <td>
                            ₹<%= String.format(
                                "%.2f",
                                rsItems.getDouble("price")
                            ) %>
                        </td>

                        <td>
                            ₹<%= String.format(
                                "%.2f",
                                rsItems.getDouble("total")
                            ) %>
                        </td>

                    </tr>

<%
                }
            }
        }
%>

                </tbody>

            </table>

        </div>


        <!-- TOTAL -->

        <div class="text-end total-box mt-3">

            Order Total:
            ₹<%= String.format("%.2f", total) %>

        </div>

    </div>

<%
    } catch (Exception e) {

        e.printStackTrace();
%>

        <div class="alert alert-danger">

            Error loading order details:
            <%= e.getMessage() %>

        </div>

<%
    }
%>

</div>

</body>
</html>