<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Orders - Seller Dashboard</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">

    <style>

        body {
            background: #f8f9fa;
        }

        .card {
            border-radius: 12px;
            border: none;
        }

        .header-title {
            font-weight: 700;
        }

    </style>

</head>


<body class="container py-4">


<!-- HEADER -->

<div class="d-flex justify-content-between align-items-center mb-4">

    <div>

        <h3 class="header-title mb-1">

            <i class="bi bi-bag-check"></i>
            My Sales

        </h3>

        <small class="text-muted">

            Books ordered from your store

        </small>

    </div>


    <a
        href="admin.jsp"
        class="btn btn-secondary">

        ← Back to Admin Dashboard

    </a>

</div>


<%

    // =========================================================
    // CHECK LOGIN
    // =========================================================

    HttpSession currentSession =
        request.getSession(false);


    if (currentSession == null ||
        currentSession.getAttribute("userId") == null) {

        response.sendRedirect("login.jsp");

        return;
    }


    int sellerId =
        ((Number) currentSession
            .getAttribute("userId"))
            .intValue();


    // =========================================================
    // GET ORDERS CONTAINING THIS SELLER'S BOOKS
    //
    // Each row represents one ordered book.
    // =========================================================

    String sql =

        "SELECT " +

        "oi.order_item_id, " +
        "oi.order_id, " +
        "oi.title, " +
        "oi.price, " +
        "oi.quantity, " +
        "oi.total AS item_total, " +

        "o.fullname, " +
        "o.email, " +
        "o.contact, " +
        "o.payment, " +
        "o.order_date " +

        "FROM order_items oi " +

        "INNER JOIN orders o " +
        "ON oi.order_id = o.order_id " +

        "WHERE oi.seller_id = ? " +

        "ORDER BY o.order_date DESC, " +
        "oi.order_item_id DESC";


    try (

        Connection con =
            DBConnection.getConnection();

        PreparedStatement ps =
            con.prepareStatement(sql)

    ) {

        ps.setInt(1, sellerId);


        try (ResultSet rs =
                 ps.executeQuery()) {


            boolean found = false;

%>


<!-- SALES TABLE -->

<div class="card shadow-sm">

    <div class="card-body">

        <div class="table-responsive">

            <table
                class="table table-bordered table-hover align-middle mb-0">


                <thead class="table-dark">

                    <tr>

                        <th>Order</th>

                        <th>Book</th>

                        <th>Customer</th>

                        <th>Email</th>

                        <th>Quantity</th>

                        <th>Amount</th>

                        <th>Payment</th>

                        <th>Order Date</th>

                        <th>Action</th>

                    </tr>

                </thead>


                <tbody>


<%

            while (rs.next()) {

                found = true;

%>


                    <tr>


                        <!-- ORDER -->

                        <td>

                            #<%= rs.getInt("order_id") %>

                        </td>


                        <!-- BOOK -->

                        <td>

                            <strong>

                                <%= rs.getString("title") %>

                            </strong>

                        </td>


                        <!-- CUSTOMER -->

                        <td>

                            <%= rs.getString("fullname") %>

                        </td>


                        <!-- EMAIL -->

                        <td>

                            <%= rs.getString("email") %>

                        </td>


                        <!-- QUANTITY -->

                        <td>

                            <%= rs.getInt("quantity") %>

                        </td>


                        <!-- SELLER'S BOOK TOTAL -->

                        <td>

                            <strong>

                                ₹<%= String.format(
                                    "%.2f",
                                    rs.getDouble("item_total")
                                ) %>

                            </strong>

                        </td>


                        <!-- PAYMENT -->

                        <td>

                            <%= rs.getString("payment") %>

                        </td>


                        <!-- DATE -->

                        <td>

                            <%= rs.getTimestamp("order_date") %>

                        </td>


                        <!-- VIEW -->

                        <td>

                            <a
                                href="order-details.jsp?orderId=<%= rs.getInt("order_id") %>"
                                class="btn btn-sm btn-primary">

                                <i class="bi bi-eye"></i>
                                View

                            </a>

                        </td>


                    </tr>


<%

            }


            if (!found) {

%>


                    <tr>

                        <td
                            colspan="9"
                            class="text-center text-muted py-5">

                            <i
                                class="bi bi-bag-x"
                                style="font-size:40px;">
                            </i>

                            <h5 class="mt-3">

                                No sales yet

                            </h5>

                            <p class="mb-0">

                                When someone buys one of
                                your books, the order will
                                appear here.

                            </p>

                        </td>

                    </tr>


<%

            }

%>


                </tbody>

            </table>

        </div>

    </div>

</div>


<%

        }

    }

    catch (Exception e) {

        e.printStackTrace();

%>


<div class="alert alert-danger mt-3">

    Error loading your sales:

    <%= e.getMessage() %>

</div>


<%

    }

%>


</body>

</html>