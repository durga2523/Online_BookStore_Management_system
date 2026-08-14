<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String orderIdParam = request.getParameter("orderId");

    String fullname = "";
    String email = "";
    String payment = "";
    double total = 0.0;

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


    // =====================================================
    // GET ORDER DETAILS
    // =====================================================

    try (
        Connection con = DBConnection.getConnection();

        PreparedStatement ps =
            con.prepareStatement(
                "SELECT fullname, email, payment, total " +
                "FROM orders " +
                "WHERE order_id=?"
            )
    ) {

        ps.setInt(1, orderId);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                fullname =
                    rs.getString("fullname");

                email =
                    rs.getString("email");

                payment =
                    rs.getString("payment");

                total =
                    rs.getDouble("total");

            } else {

                response.sendRedirect("books.jsp");
                return;
            }
        }

    } catch (Exception e) {

        e.printStackTrace();

        response.sendRedirect(
            "books.jsp?error=orderNotFound"
        );

        return;
    }
%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1">

    <title>Order Confirmation - BookSwap</title>


    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">


    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
        rel="stylesheet">


    <link
        href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400;600;700&display=swap"
        rel="stylesheet">


    <style>

        body {

            background: #f8f9fa;

            font-family:
                "EB Garamond",
                serif;

        }


        .confirmation-container {

            margin: 80px auto;

            max-width: 700px;

            text-align: center;

        }


        .card {

            border-radius: 12px;

            box-shadow:
                0px 4px 10px
                rgba(0,0,0,0.1);

        }


        .checkmark {

            font-size: 80px;

            color: green;

        }


        .btn {

            background-color:
                rgb(237,156,4);

            border: none;

        }


        .btn:hover {

            background-color:
                rgb(255,180,40);

            color: #343a40;

        }

    </style>

</head>


<body>


<!-- NAVBAR -->

<nav
    class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container-fluid">

        <a
            class="navbar-brand"
            href="home.jsp">

            BookSwap

        </a>

    </div>

</nav>


<!-- CONFIRMATION -->

<div
    class="container confirmation-container">


    <div class="card p-5">


        <div class="checkmark">

            ✔

        </div>


        <h2 class="mb-3">

            Thank You,
            <%= fullname %>!

        </h2>


        <p class="mb-4">

            Your order has been placed
            successfully.

            <br>

            Order ID:
            <strong>
                #<%= orderId %>
            </strong>

        </p>


        <!-- ORDER INFORMATION -->

        <table
            class="table table-bordered text-start mt-4">


            <tr>

                <th>
                    Order ID
                </th>

                <td>
                    #<%= orderId %>
                </td>

            </tr>


            <tr>

                <th>
                    Email
                </th>

                <td>

                    <%= email %>

                </td>

            </tr>


            <tr>

                <th>
                    Payment Method
                </th>

                <td>

                    <%= payment %>

                </td>

            </tr>


            <tr>

                <th>
                    Total Amount
                </th>

                <td>

                    ₹<%= String.format(
                        "%.2f",
                        total
                    ) %>

                </td>

            </tr>


        </table>


        <!-- BUTTONS -->

        <div class="mt-4">

            <a
                href="books.jsp"
                class="btn">

                Continue Shopping

            </a>


        </div>


    </div>

</div>


</body>

</html>