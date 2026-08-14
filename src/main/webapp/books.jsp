<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="model.CartItem" %>
<%@ page import="util.DBConnection" %>

<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Readers’ Choice | Book Catalog</title>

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
            background: #f7f7f9;
            font-family: "EB Garamond", serif;
            font-optical-sizing: auto;
            font-style: normal;
        }


        header {
            background: rgb(237,156,4);
            color: white;
            padding: 18px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
        }


        header h2 {
            font-family: "Georgia", serif;
            font-weight: bold;
            letter-spacing: 1px;
        }


        .cart {
            color: white;
            text-decoration: none;
        }


        .cart:hover {
            color: #222;
        }


        .book-card {
            transition: transform 0.25s ease;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }


        .book-card:hover {
            transform: translateY(-5px);
        }


        .btn-warning {
            background-color: rgb(237,156,4);
            border: none;
        }


        .book-img {
            width: 100%;
            height: 260px;
            object-fit: contain;
            background: #fff;
            padding: 10px;
        }


        .search-box {
            max-width: 500px;
        }

    </style>

</head>


<body>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>


<!-- =========================================================
     HEADER
========================================================= -->

<header class="d-flex align-items-center px-3">


    <!-- Logo -->

    <h2 class="mb-0">

        Readers’ Choice

    </h2>


    <!-- Search Bar -->

    <form
        class="d-flex mx-auto search-box w-50"
        method="get"
        action="books.jsp">


        <input
            class="form-control me-2"
            type="search"
            name="q"
            placeholder="Search books by title, author, or category..."
            value="<%= request.getParameter("q") != null
                    ? request.getParameter("q")
                    : "" %>">


        <button
            class="btn btn-dark"
            type="submit">

            <i class="bi bi-search"></i>

        </button>

    </form>


    <!-- Right Side -->

    <div class="d-flex align-items-center gap-3">


        <!-- Cart -->

        <a
            class="cart fs-4"
            href="cart.jsp"
            title="View Cart">

            <i class="bi bi-cart-fill"></i>

        </a>


        <!-- Back to Home -->

        <a
            href="home.jsp"
            class="btn btn-light">

            Back

        </a>

    </div>

</header>


<!-- =========================================================
     BOOKS CATALOG
========================================================= -->

<div class="container py-5">

    <div class="row g-4">


<%

    List<CartItem> cart =
        (List<CartItem>) session.getAttribute("cart");

    String query =
        request.getParameter("q");


    String sql;


    if (query != null &&
        !query.trim().isEmpty()) {

        sql =
            "SELECT * FROM books " +
            "WHERE title LIKE ? " +
            "OR author LIKE ? " +
            "OR category LIKE ? " +
            "ORDER BY created_at DESC";

    } else {

        sql =
            "SELECT * FROM books " +
            "ORDER BY created_at DESC";
    }


    try (
        Connection con =
            DBConnection.getConnection();

        PreparedStatement ps =
            con.prepareStatement(sql)
    ) {


        // =====================================================
        // SEARCH PARAMETERS
        // =====================================================

        if (query != null &&
            !query.trim().isEmpty()) {

            String search =
                "%" + query + "%";

            ps.setString(1, search);
            ps.setString(2, search);
            ps.setString(3, search);
        }


        try (
            ResultSet rs =
                ps.executeQuery()
        ) {


            boolean found = false;


            // =================================================
            // DISPLAY BOOKS
            // =================================================

            while (rs.next()) {

                found = true;


                int bookId =
                    rs.getInt("book_id");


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


        <!-- =================================================
             BOOK CARD
        ================================================== -->

        <div class="col-md-3">

            <div class="card book-card h-100">


                <!-- Book Image -->

                <img
                    src="<%= rs.getString("image_url") != null
                        ? rs.getString("image_url")
                        : "images/placeholder.png" %>"

                    class="card-img-top book-img"

                    alt="cover">


                <div class="card-body d-flex flex-column">


                    <!-- Title -->

                    <h5 class="card-title text-truncate">

                        <%= rs.getString("title") %>

                    </h5>


                    <!-- Author -->

                    <p class="card-text text-muted mb-1">

                        <%= rs.getString("author") %>

                    </p>


                    <!-- Category -->

                    <p class="text-muted small">

                        <em>
                            <%= rs.getString("category") %>
                        </em>

                    </p>


                    <!-- Price -->

                    <p class="mb-2 fw-bold">

                        ₹<%= rs.getDouble("price") %>

                    </p>


                    <!-- Buttons -->

                    <div class="mt-auto d-flex flex-wrap gap-2">


                        <% if (inCart) { %>


                            <!-- Already in Cart -->

                            <a
                                href="cart.jsp"
                                class="btn btn-sm btn-warning">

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
                                    class="btn btn-sm btn-warning">

                                    Add to Cart

                                </button>


                            </form>


                        <% } %>


                        <!-- Details -->

                        <a
                            href="book-details.jsp?id=<%= bookId %>"
                            class="btn btn-sm btn-outline-dark">

                            Details

                        </a>


                        <!-- Buy Now -->

                        <a
                            href="checkout.jsp?bookId=<%= bookId %>"
                            class="btn btn-sm btn-dark">

                            Buy Now

                        </a>


                    </div>

                </div>

            </div>

        </div>


<%

            }


            // =================================================
            // NO BOOKS FOUND
            // =================================================

            if (!found) {

%>


        <div class="text-center mt-5">

            <h5 class="text-muted">

                No books found for
                “<%= query != null ? query : "" %>”

            </h5>

        </div>


<%

            }

        }


    } catch (Exception e) {

        e.printStackTrace();

%>


        <p class="text-danger text-center mt-5">

            ⚠ Error loading books

        </p>


<%

    }

%>


    </div>

</div>


</body>

</html>