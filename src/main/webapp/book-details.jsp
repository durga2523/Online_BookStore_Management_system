<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.util.List" %>
<%@ page import="model.CartItem" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" %>

<%
    // =========================================================
    // VALIDATE BOOK ID
    // =========================================================

    String idStr = request.getParameter("id");

    if (idStr == null || idStr.trim().isEmpty()) {
        response.sendRedirect("books.jsp");
        return;
    }

    int bookId;

    try {
        bookId = Integer.parseInt(idStr);
    } catch (NumberFormatException e) {
        response.sendRedirect("books.jsp");
        return;
    }


    // =========================================================
    // BOOK VARIABLES
    // =========================================================

    String title = "";
    String author = "";
    String category = "";
    String description = "";
    String image = "";

    double price = 0.0;

    boolean found = false;


    // =========================================================
    // GET BOOK FROM DATABASE
    // =========================================================

    String sql =
        "SELECT book_id, title, author, category, " +
        "description, price, image_url " +
        "FROM books " +
        "WHERE book_id = ?";


    try (
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(sql)
    ) {

        ps.setInt(1, bookId);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                found = true;

                title = rs.getString("title");
                author = rs.getString("author");
                category = rs.getString("category");
                description = rs.getString("description");
                price = rs.getDouble("price");
                image = rs.getString("image_url");
            }
        }

    } catch (Exception e) {

        log(
            "Error loading book details for id=" + bookId,
            e
        );
    }


    // =========================================================
    // BOOK NOT FOUND
    // =========================================================

    if (!found) {

        response.sendRedirect("books.jsp");

        return;
    }


    // =========================================================
    // CHECK WHETHER BOOK IS ALREADY IN CART
    // =========================================================

    @SuppressWarnings("unchecked")
    List<CartItem> cart =
        (List<CartItem>) session.getAttribute("cart");

    boolean inCart = false;


    if (cart != null) {

        for (CartItem item : cart) {

            if (item.getBookId() == bookId) {

                inCart = true;

                break;
            }
        }
    }
%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>
        <%= title %> - Book Details
    </title>


    <!-- Bootstrap -->

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">


    <!-- Bootstrap Icons -->

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
        rel="stylesheet">


    <!-- Google Font -->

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
        }


        .book-img {

            max-height: 450px;

            width: 100%;

            object-fit: contain;

            background: #fff;

            border: 1px solid #ddd;

            border-radius: 12px;

            padding: 12px;

            box-shadow:
                0 4px 12px rgba(0,0,0,0.1);
        }


        h2 {

            font-weight: bold;

            font-size: 2rem;
        }


        .book-author {

            font-size: 1rem;

            color: #6c757d;
        }


        .book-category {

            font-size: 0.95rem;

            font-weight: 600;

            color: #495057;

            margin-bottom: 12px;
        }


        .book-price {

            font-size: 1.6rem;

            font-weight: bold;

            color: #28a745;

            margin-bottom: 18px;
        }


        .btn-warning {

            background-color: rgb(237,156,4);

            border: none;

            font-weight: 600;
        }


        .btn-dark {

            font-weight: 600;
        }


        .btn-outline-secondary {

            font-weight: 500;
        }


        .description-box {

            background: #fff;

            padding: 15px;

            border-radius: 8px;

            border: 1px solid #ddd;

            font-size: 0.95rem;

            line-height: 1.6;

            box-shadow:
                0 2px 6px rgba(0,0,0,0.05);
        }

    </style>

</head>


<body>


<div class="container py-5">

    <div class="row g-5">


        <!-- =================================================
             BOOK IMAGE
        ================================================== -->

        <div class="col-md-5 text-center">

            <img
                src="<%= request.getContextPath() + "/" +
                    (image != null && !image.isEmpty()
                        ? image
                        : "images/placeholder.png") %>"

                class="book-img"

                alt="Book Cover">

        </div>


        <!-- =================================================
             BOOK INFORMATION
        ================================================== -->

        <div class="col-md-7">

            <h2>
                <%= title %>
            </h2>


            <p class="book-author">

                by <%= author %>

            </p>


            <p class="book-category">

                <%= category %>

            </p>


            <p class="book-price">

                ₹<%= String.format("%.2f", price) %>

            </p>


            <!-- =================================================
                 DESCRIPTION
            ================================================== -->

            <div class="description-box mb-4">

                <%=

                    (description != null &&
                     !description.trim().isEmpty())

                    ? description

                    : "No description available for this book."

                %>

            </div>


            <!-- =================================================
                 ACTION BUTTONS
            ================================================== -->

            <div class="mt-3">


                <% if (inCart) { %>

                    <!-- Already in Cart -->

                    <a
                        href="cart.jsp"
                        class="btn btn-warning me-2">

                        Go to Cart

                    </a>


                <% } else { %>

                    <!-- Add to Cart -->

                    <form
                        action="CartServlet"
                        method="post"
                        style="display:inline;">

                        <input
                            type="hidden"
                            name="action"
                            value="add">


                        <input
                            type="hidden"
                            name="bookId"
                            value="<%= bookId %>">


                        <button
                            type="submit"
                            class="btn btn-warning me-2">

                            Add to Cart

                        </button>

                    </form>

                <% } %>


                <!-- Buy Now -->

                <a
                    href="checkout.jsp?bookId=<%= bookId %>"
                    class="btn btn-dark me-2">

                    Buy Now

                </a>


                <!-- Back -->

                <a
                    href="books.jsp"
                    class="btn btn-outline-secondary">

                    <i class="bi bi-arrow-left"></i>

                    Back

                </a>

            </div>

        </div>

    </div>

</div>


</body>

</html>