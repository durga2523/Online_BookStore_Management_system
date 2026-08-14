<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // =========================================================
    // CHECK LOGIN
    // =========================================================

    Integer userId = (Integer) session.getAttribute("userId");
    String username = (String) session.getAttribute("username");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <title>My Seller Dashboard - Swappers</title>

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
        rel="stylesheet">

    <!-- Google Font -->
    <link
        href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400;600;700&display=swap"
        rel="stylesheet">

    <style>

        body {
            background: url('<%= request.getContextPath() %>/images/Admin.jpg')
                        no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            font-family: "EB Garamond", serif;
        }

        .dashboard-container {
            min-height: 100vh;
            padding: 30px;
        }

        .top-bar {
            background: rgba(0, 0, 0, 0.65);
            border-radius: 12px;
            padding: 15px 20px;
            margin-bottom: 20px;
        }

        .top-bar h2 {
            margin: 0;
            color: white;
            font-weight: 700;
        }

        .welcome-text {
            color: white;
            margin: 0;
        }

        .card {
            border: none;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.94);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
        }

        .btn-custom {
            background-color: rgb(237, 156, 4);
            border: none;
            color: white;
        }

        .btn-custom:hover {
            background-color: rgb(255, 180, 40);
            color: #343a40;
        }

        .img-thumb {
            width: 60px;
            height: 80px;
            object-fit: cover;
            border-radius: 5px;
        }

        .empty-state {
            padding: 40px;
            text-align: center;
            color: #777;
        }

        .empty-state i {
            font-size: 50px;
        }

        .table td,
        .table th {
            vertical-align: middle;
        }

        .dashboard-title {
            font-weight: 700;
        }

    </style>

</head>


<body>

<div class="dashboard-container">


    <!-- =====================================================
         TOP BAR
         ===================================================== -->

    <div class="top-bar d-flex justify-content-between align-items-center">

        <div>

            <h2>
                <i class="bi bi-shop"></i>
                My Seller Dashboard
            </h2>

            <p class="welcome-text">
                Welcome,
                <strong>
                    <%= username != null ? username : "User" %>
                </strong>
            </p>

        </div>


        <div class="d-flex gap-2">


            <!-- Dashboard -->

            <a
                href="home.jsp"
                class="btn btn-light">

                <i class="bi bi-book"></i>
                Dashboard

            </a>


            <!-- Orders -->

            <a
                href="admin-orders.jsp"
                class="btn btn-light">

                <i class="bi bi-box-seam"></i>
                Orders

            </a>


            <!-- Logout -->

            <a
                href="logout"
                class="btn btn-custom">

                <i class="bi bi-box-arrow-right"></i>
                Logout

            </a>

        </div>

    </div>


    <!-- =====================================================
         ADD NEW BOOK
         ===================================================== -->

    <div class="card p-4 mb-4">

        <h4 class="dashboard-title mb-3">

            <i class="bi bi-plus-circle"></i>
            Publish a New Book

        </h4>

        <p class="text-muted">

            Add a book to the public bookstore.
            Other users will be able to see and purchase your book.

        </p>


        <form
            action="book"
            method="post"
            enctype="multipart/form-data">


            <input
                type="hidden"
                name="action"
                value="add">


            <div class="row g-3">


                <!-- Title -->

                <div class="col-md-4">

                    <label class="form-label">
                        Book Title
                    </label>

                    <input
                        type="text"
                        name="title"
                        class="form-control"
                        placeholder="Enter book title"
                        required>

                </div>


                <!-- Author -->

                <div class="col-md-3">

                    <label class="form-label">
                        Author
                    </label>

                    <input
                        type="text"
                        name="author"
                        class="form-control"
                        placeholder="Author name"
                        required>

                </div>


                <!-- Category -->

                <div class="col-md-2">

                    <label class="form-label">
                        Category
                    </label>

                    <input
                        type="text"
                        name="category"
                        class="form-control"
                        placeholder="category">

                </div>


                <!-- Price -->

                <div class="col-md-3">

                    <label class="form-label">
                        Price
                    </label>

                    <div class="input-group">

                        <span class="input-group-text">
                            ₹
                        </span>

                        <input
                            type="number"
                            name="price"
                            class="form-control"
                            step="0.01"
                            min="0"
                            placeholder="0"
                            required>

                    </div>

                </div>


                <!-- Image -->

                <div class="col-md-12">

                    <label class="form-label">
                        Book Cover
                    </label>

                    <input
                        type="file"
                        name="image"
                        class="form-control"
                        accept="image/*">

                </div>


                <!-- Description -->

                <div class="col-md-12">

                    <label class="form-label">
                        Description
                    </label>

                    <textarea
                        name="description"
                        class="form-control"
                        rows="4"
                        placeholder="Write a short description about the book"></textarea>

                </div>


                <!-- Submit -->

                <div class="col-md-12">

                    <button
                        type="submit"
                        class="btn btn-custom">

                        <i class="bi bi-cloud-upload"></i>
                        Publish Book

                    </button>

                </div>

            </div>

        </form>

    </div>


    <!-- =====================================================
         MY PUBLISHED BOOKS
         ===================================================== -->

    <div class="card p-4">


        <div class="d-flex justify-content-between align-items-center mb-3">


            <div>

                <h4 class="dashboard-title mb-1">

                    <i class="bi bi-journal-bookmark"></i>
                    My Published Books

                </h4>

                <small class="text-muted">

                    Only books published by your account are shown here.

                </small>

            </div>


            <!-- Search -->

            <form
                method="get"
                action="admin.jsp"
                class="d-flex">

                <input
                    type="text"
                    name="q"
                    class="form-control me-2"
                    placeholder="Search my books..."
                    value="<%= request.getParameter("q") != null
                            ? request.getParameter("q")
                            : "" %>">

                <button
                    type="submit"
                    class="btn btn-custom">

                    <i class="bi bi-search"></i>

                </button>

            </form>

        </div>


        <!-- =================================================
             BOOK TABLE
             ================================================= -->

        <div class="table-responsive">

            <table class="table table-striped table-hover">

                <thead class="table-dark">

                    <tr>

                        <th>#</th>
                        <th>Cover</th>
                        <th>Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Actions</th>

                    </tr>

                </thead>


                <tbody>

<%

    String searchQuery =
        request.getParameter("q");


    String sql =
        "SELECT book_id, title, author, category, price, " +
        "description, image_url " +
        "FROM books " +
        "WHERE seller_id = ?";


    if (searchQuery != null &&
        !searchQuery.trim().isEmpty()) {

        sql +=
            " AND (title LIKE ? " +
            "OR author LIKE ? " +
            "OR category LIKE ?)";
    }


    sql += " ORDER BY book_id DESC";


    boolean hasBooks = false;


    try (
        Connection connection =
            util.DBConnection.getConnection();

        PreparedStatement preparedStatement =
            connection.prepareStatement(sql)
    ) {


        int parameterIndex = 1;


        // Current logged-in seller

        preparedStatement.setInt(
            parameterIndex++,
            userId
        );


        // Search

        if (searchQuery != null &&
            !searchQuery.trim().isEmpty()) {

            String searchValue =
                "%" + searchQuery.trim() + "%";


            preparedStatement.setString(
                parameterIndex++,
                searchValue
            );

            preparedStatement.setString(
                parameterIndex++,
                searchValue
            );

            preparedStatement.setString(
                parameterIndex++,
                searchValue
            );
        }


        try (
            ResultSet resultSet =
                preparedStatement.executeQuery()
        ) {


            int index = 1;


            while (resultSet.next()) {

                hasBooks = true;


                int bookId =
                    resultSet.getInt("book_id");

                String title =
                    resultSet.getString("title");

                String author =
                    resultSet.getString("author");

                String category =
                    resultSet.getString("category");

                String description =
                    resultSet.getString("description");

                String imageUrl =
                    resultSet.getString("image_url");

                double price =
                    resultSet.getDouble("price");

%>

                    <tr>


                        <!-- Number -->

                        <td>
                            <%= index++ %>
                        </td>


                        <!-- Cover -->

                        <td>

<%

    if (imageUrl != null &&
        !imageUrl.trim().isEmpty()) {

%>

                            <img
                                src="<%= imageUrl %>"
                                class="img-thumb"
                                alt="Book Cover">

<%

    } else {

%>

                            <div
                                class="bg-secondary text-white rounded d-flex align-items-center justify-content-center"
                                style="width:60px;height:80px;">

                                <i class="bi bi-book"></i>

                            </div>

<%

    }

%>

                        </td>


                        <!-- Title -->

                        <td>

                            <strong>
                                <%= title %>
                            </strong>

                        </td>


                        <!-- Author -->

                        <td>
                            <%= author != null ? author : "-" %>
                        </td>


                        <!-- Category -->

                        <td>
                            <%= category != null ? category : "-" %>
                        </td>


                        <!-- Price -->

                        <td>

                            <strong>
                                ₹<%= String.format("%.2f", price) %>
                            </strong>

                        </td>


                        <!-- Actions -->

                        <td>


                            <!-- Edit -->

                            <button
                                type="button"
                                class="btn btn-sm btn-warning"
                                data-bs-toggle="modal"
                                data-bs-target="#editModal<%= bookId %>"
                                title="Edit Book">

                                <i class="bi bi-pencil-fill"></i>

                            </button>


                            <!-- Delete -->

                            <form
                                action="book"
                                method="post"
                                class="d-inline">

                                <input
                                    type="hidden"
                                    name="action"
                                    value="delete">

                                <input
                                    type="hidden"
                                    name="id"
                                    value="<%= bookId %>">

                                <button
                                    type="submit"
                                    class="btn btn-sm btn-danger"
                                    title="Delete Book"
                                    onclick="return confirm(
                                        'Are you sure you want to delete this book?'
                                    );">

                                    <i class="bi bi-trash-fill"></i>

                                </button>

                            </form>


                        </td>

                    </tr>


                    <!-- =================================================
                         EDIT MODAL
                         ================================================= -->

                    <div
                        class="modal fade"
                        id="editModal<%= bookId %>"
                        tabindex="-1"
                        aria-hidden="true">


                        <div class="modal-dialog modal-lg">

                            <div class="modal-content">


                                <form
                                    action="book"
                                    method="post"
                                    enctype="multipart/form-data">


                                    <div class="modal-header">

                                        <h5 class="modal-title">

                                            <i class="bi bi-pencil-square"></i>
                                            Edit Book

                                        </h5>


                                        <button
                                            type="button"
                                            class="btn-close"
                                            data-bs-dismiss="modal">
                                        </button>

                                    </div>


                                    <div class="modal-body">


                                        <input
                                            type="hidden"
                                            name="action"
                                            value="update">


                                        <input
                                            type="hidden"
                                            name="id"
                                            value="<%= bookId %>">


                                        <!-- Title -->

                                        <div class="mb-3">

                                            <label class="form-label">
                                                Title
                                            </label>

                                            <input
                                                type="text"
                                                name="title"
                                                value="<%= title %>"
                                                class="form-control"
                                                required>

                                        </div>


                                        <div class="row g-3">


                                            <!-- Author -->

                                            <div class="col-md-4">

                                                <label class="form-label">
                                                    Author
                                                </label>

                                                <input
                                                    type="text"
                                                    name="author"
                                                    value="<%= author != null ? author : "" %>"
                                                    class="form-control">

                                            </div>


                                            <!-- Category -->

                                            <div class="col-md-4">

                                                <label class="form-label">
                                                    Category
                                                </label>

                                                <input
                                                    type="text"
                                                    name="category"
                                                    value="<%= category != null ? category : "" %>"
                                                    class="form-control">

                                            </div>


                                            <!-- Price -->

                                            <div class="col-md-4">

                                                <label class="form-label">
                                                    Price
                                                </label>

                                                <input
                                                    type="number"
                                                    name="price"
                                                    value="<%= price %>"
                                                    step="0.01"
                                                    min="0"
                                                    class="form-control"
                                                    required>

                                            </div>

                                        </div>


                                        <!-- Description -->

                                        <div class="mt-3">

                                            <label class="form-label">
                                                Description
                                            </label>

                                            <textarea
                                                name="description"
                                                class="form-control"
                                                rows="4"><%= description != null ? description : "" %></textarea>

                                        </div>


                                        <!-- Image -->

                                        <div class="mt-3">

                                            <label class="form-label">
                                                Change Cover
                                            </label>

                                            <input
                                                type="file"
                                                name="image"
                                                accept="image/*"
                                                class="form-control">

                                            <small class="text-muted">
                                                Leave empty to keep the existing cover.
                                            </small>

                                        </div>

                                    </div>


                                    <div class="modal-footer">


                                        <button
                                            type="submit"
                                            class="btn btn-primary">

                                            <i class="bi bi-check-circle"></i>
                                            Save Changes

                                        </button>


                                        <button
                                            type="button"
                                            class="btn btn-secondary"
                                            data-bs-dismiss="modal">

                                            Close

                                        </button>

                                    </div>


                                </form>

                            </div>

                        </div>

                    </div>

<%

            }


            if (!hasBooks) {

%>

                    <tr>

                        <td
                            colspan="7"
                            class="empty-state">

                            <i class="bi bi-book"></i>

                            <h5 class="mt-3">
                                No books found
                            </h5>

                            <p>
                                You haven't published any books yet.
                            </p>

                        </td>

                    </tr>

<%

            }

        }


    } catch (Exception e) {

%>

                    <tr>

                        <td
                            colspan="7"
                            class="text-danger text-center p-4">

                            <i class="bi bi-exclamation-triangle"></i>

                            Unable to load your books.

                            <br>

                            <small>
                                <%= e.getMessage() %>
                            </small>

                        </td>

                    </tr>

<%

        e.printStackTrace();

    }

%>

                </tbody>

            </table>

        </div>

    </div>

</div>


<!-- Bootstrap JavaScript -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>


</body>

</html>