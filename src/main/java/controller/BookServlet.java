package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import util.DBConnection;

@WebServlet("/book")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,       // 5 MB
    maxRequestSize = 10 * 1024 * 1024    // 10 MB
)
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // =========================================================
    // DO POST
    // =========================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // -----------------------------------------------------
        // Check action
        // -----------------------------------------------------

        if (action == null || action.trim().isEmpty()) {
            response.sendRedirect("admin.jsp?error=invalidAction");
            return;
        }

        // -----------------------------------------------------
        // Get existing session
        // -----------------------------------------------------

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // -----------------------------------------------------
        // Get logged-in user's ID
        // -----------------------------------------------------

        Object userIdObject = session.getAttribute("userId");

        if (userIdObject == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int sellerId;

        try {
            sellerId = ((Number) userIdObject).intValue();
        } catch (Exception e) {
            response.sendRedirect("login.jsp");
            return;
        }

        // -----------------------------------------------------
        // Process action
        // -----------------------------------------------------

        try (Connection connection = DBConnection.getConnection()) {

            switch (action) {

                case "add":
                    addBook(
                        request,
                        response,
                        connection,
                        sellerId
                    );
                    break;

                case "update":
                    updateBook(
                        request,
                        response,
                        connection,
                        sellerId
                    );
                    break;

                case "delete":
                    deleteBook(
                        request,
                        response,
                        connection,
                        sellerId
                    );
                    break;

                default:
                    response.sendRedirect(
                        "admin.jsp?error=invalidAction"
                    );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "admin.jsp?error=exception"
            );
        }
    }


    // =========================================================
    // ADD BOOK
    // =========================================================

    private void addBook(
            HttpServletRequest request,
            HttpServletResponse response,
            Connection connection,
            int sellerId)
            throws Exception {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String priceValue = request.getParameter("price");

        // -----------------------------------------------------
        // Validate input
        // -----------------------------------------------------

        if (title == null || title.trim().isEmpty()) {
            response.sendRedirect(
                "admin.jsp?error=titleRequired"
            );
            return;
        }

        if (author == null || author.trim().isEmpty()) {
            response.sendRedirect(
                "admin.jsp?error=authorRequired"
            );
            return;
        }

        if (priceValue == null || priceValue.trim().isEmpty()) {
            response.sendRedirect(
                "admin.jsp?error=priceRequired"
            );
            return;
        }

        double price;

        try {

            price = Double.parseDouble(priceValue);

            if (price < 0) {
                response.sendRedirect(
                    "admin.jsp?error=invalidPrice"
                );
                return;
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                "admin.jsp?error=invalidPrice"
            );
            return;
        }

        // -----------------------------------------------------
        // Upload image
        // -----------------------------------------------------

        String imageUrl = uploadImage(request);

        // -----------------------------------------------------
        // Insert book
        // -----------------------------------------------------

        String sql =
            "INSERT INTO books " +
            "(seller_id, title, author, category, price, " +
            "description, image_url, created_at) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, NOW())";

        try (PreparedStatement preparedStatement =
                 connection.prepareStatement(sql)) {

            preparedStatement.setInt(
                1,
                sellerId
            );

            preparedStatement.setString(
                2,
                title.trim()
            );

            preparedStatement.setString(
                3,
                author.trim()
            );

            preparedStatement.setString(
                4,
                category != null
                    ? category.trim()
                    : ""
            );

            preparedStatement.setDouble(
                5,
                price
            );

            preparedStatement.setString(
                6,
                description != null
                    ? description.trim()
                    : ""
            );

            preparedStatement.setString(
                7,
                imageUrl
            );

            preparedStatement.executeUpdate();
        }

        response.sendRedirect(
            "admin.jsp?success=bookAdded"
        );
    }


    // =========================================================
    // UPDATE BOOK
    // =========================================================

    private void updateBook(
            HttpServletRequest request,
            HttpServletResponse response,
            Connection connection,
            int sellerId)
            throws Exception {

        String idValue = request.getParameter("id");

        if (idValue == null || idValue.trim().isEmpty()) {
            response.sendRedirect(
                "admin.jsp?error=invalidBook"
            );
            return;
        }

        int bookId;

        try {

            bookId = Integer.parseInt(idValue);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                "admin.jsp?error=invalidBook"
            );
            return;
        }


        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        String description = request.getParameter("description");
        String priceValue = request.getParameter("price");


        // -----------------------------------------------------
        // Validate input
        // -----------------------------------------------------

        if (title == null || title.trim().isEmpty()
                || author == null || author.trim().isEmpty()
                || priceValue == null
                || priceValue.trim().isEmpty()) {

            response.sendRedirect(
                "admin.jsp?error=missingData"
            );
            return;
        }


        double price;

        try {

            price = Double.parseDouble(priceValue);

            if (price < 0) {
                response.sendRedirect(
                    "admin.jsp?error=invalidPrice"
                );
                return;
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                "admin.jsp?error=invalidPrice"
            );
            return;
        }


        // -----------------------------------------------------
        // Get existing image
        //
        // IMPORTANT:
        // seller_id is checked here.
        //
        // This prevents Seller B from editing
        // Seller A's book.
        // -----------------------------------------------------

        String oldImage = null;

        String selectSql =
            "SELECT image_url " +
            "FROM books " +
            "WHERE book_id = ? " +
            "AND seller_id = ?";

        try (PreparedStatement preparedStatement =
                 connection.prepareStatement(selectSql)) {

            preparedStatement.setInt(
                1,
                bookId
            );

            preparedStatement.setInt(
                2,
                sellerId
            );

            try (ResultSet resultSet =
                     preparedStatement.executeQuery()) {

                if (resultSet.next()) {

                    oldImage =
                        resultSet.getString("image_url");

                } else {

                    response.sendRedirect(
                        "admin.jsp?error=notOwner"
                    );
                    return;
                }
            }
        }


        // -----------------------------------------------------
        // Upload new image if provided
        // -----------------------------------------------------

        String newImage =
            uploadImage(request);

        String imageUrl = oldImage;

        if (newImage != null) {
            imageUrl = newImage;
        }


        // -----------------------------------------------------
        // Update book
        //
        // IMPORTANT:
        // book_id + seller_id
        // -----------------------------------------------------

        String updateSql =
            "UPDATE books SET " +
            "title = ?, " +
            "author = ?, " +
            "category = ?, " +
            "price = ?, " +
            "description = ?, " +
            "image_url = ? " +
            "WHERE book_id = ? " +
            "AND seller_id = ?";

        try (PreparedStatement preparedStatement =
                 connection.prepareStatement(updateSql)) {

            preparedStatement.setString(
                1,
                title.trim()
            );

            preparedStatement.setString(
                2,
                author.trim()
            );

            preparedStatement.setString(
                3,
                category != null
                    ? category.trim()
                    : ""
            );

            preparedStatement.setDouble(
                4,
                price
            );

            preparedStatement.setString(
                5,
                description != null
                    ? description.trim()
                    : ""
            );

            preparedStatement.setString(
                6,
                imageUrl
            );

            preparedStatement.setInt(
                7,
                bookId
            );

            preparedStatement.setInt(
                8,
                sellerId
            );

            int rowsUpdated =
                preparedStatement.executeUpdate();

            if (rowsUpdated == 0) {

                response.sendRedirect(
                    "admin.jsp?error=notOwner"
                );
                return;
            }
        }


        response.sendRedirect(
            "admin.jsp?success=bookUpdated"
        );
    }


    // =========================================================
    // DELETE BOOK
    // =========================================================

    private void deleteBook(
            HttpServletRequest request,
            HttpServletResponse response,
            Connection connection,
            int sellerId)
            throws Exception {

        String idValue =
            request.getParameter("id");

        if (idValue == null ||
            idValue.trim().isEmpty()) {

            response.sendRedirect(
                "admin.jsp?error=invalidBook"
            );
            return;
        }


        int bookId;

        try {

            bookId =
                Integer.parseInt(idValue);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                "admin.jsp?error=invalidBook"
            );
            return;
        }


        // -----------------------------------------------------
        // Delete ONLY the logged-in seller's book
        // -----------------------------------------------------

        String sql =
            "DELETE FROM books " +
            "WHERE book_id = ? " +
            "AND seller_id = ?";


        try (PreparedStatement preparedStatement =
                 connection.prepareStatement(sql)) {

            preparedStatement.setInt(
                1,
                bookId
            );

            preparedStatement.setInt(
                2,
                sellerId
            );

            int rowsDeleted =
                preparedStatement.executeUpdate();


            if (rowsDeleted > 0) {

                response.sendRedirect(
                    "admin.jsp?success=bookDeleted"
                );

            } else {

                response.sendRedirect(
                    "admin.jsp?error=notOwner"
                );
            }
        }
    }


    // =========================================================
    // IMAGE UPLOAD
    // =========================================================

    private String uploadImage(
            HttpServletRequest request)
            throws Exception {

        Part imagePart =
            request.getPart("image");


        // -----------------------------------------------------
        // No image selected
        // -----------------------------------------------------

        if (imagePart == null ||
            imagePart.getSubmittedFileName() == null ||
            imagePart.getSubmittedFileName().trim().isEmpty()) {

            return null;
        }


        // -----------------------------------------------------
        // Get original file name
        // -----------------------------------------------------

        String originalFileName =
            Paths
                .get(
                    imagePart.getSubmittedFileName()
                )
                .getFileName()
                .toString();


        // -----------------------------------------------------
        // Get extension
        // -----------------------------------------------------

        String extension = "";

        int dotIndex =
            originalFileName.lastIndexOf('.');

        if (dotIndex >= 0) {

            extension =
                originalFileName.substring(dotIndex);
        }


        // -----------------------------------------------------
        // Allow only image extensions
        // -----------------------------------------------------

        String lowerExtension =
            extension.toLowerCase();

        if (!lowerExtension.equals(".jpg")
                && !lowerExtension.equals(".jpeg")
                && !lowerExtension.equals(".png")
                && !lowerExtension.equals(".gif")
                && !lowerExtension.equals(".webp")) {

            throw new ServletException(
                "Only JPG, JPEG, PNG, GIF and WEBP images are allowed."
            );
        }


        // -----------------------------------------------------
        // Generate unique file name
        // -----------------------------------------------------

        String fileName =
            UUID.randomUUID().toString()
            + extension;


        // -----------------------------------------------------
        // Create images folder
        // -----------------------------------------------------

        String uploadPath =
            request.getServletContext()
                   .getRealPath("")
            + File.separator
            + "images";


        File uploadDirectory =
            new File(uploadPath);


        if (!uploadDirectory.exists()) {

            if (!uploadDirectory.mkdirs()) {

                throw new IOException(
                    "Unable to create image directory."
                );
            }
        }


        // -----------------------------------------------------
        // Save image
        // -----------------------------------------------------

        String filePath =
            uploadPath
            + File.separator
            + fileName;


        imagePart.write(filePath);


        // -----------------------------------------------------
        // Save relative path in database
        // -----------------------------------------------------

        return "images/" + fileName;
    }
}