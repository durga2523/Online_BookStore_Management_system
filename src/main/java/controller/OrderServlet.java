package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import model.CartItem;
import util.DBConnection;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        // =====================================================
        // CUSTOMER DETAILS
        // =====================================================

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String payment = request.getParameter("payment");


        // =====================================================
        // GET SESSION
        // =====================================================

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }


        // =====================================================
        // BUY NOW SUPPORT
        // =====================================================

        String bookIdParameter =
                request.getParameter("bookId");

        if (bookIdParameter != null &&
            !bookIdParameter.trim().isEmpty()) {

            try {

                int bookId =
                        Integer.parseInt(bookIdParameter);

                CartItem buyNowItem =
                        getBookAsCartItem(bookId);

                if (buyNowItem == null) {

                    response.sendRedirect(
                            "checkout.jsp?error=bookNotFound"
                    );

                    return;
                }

                // Create temporary one-book cart
                cart = new ArrayList<>();

                cart.add(buyNowItem);

            } catch (NumberFormatException e) {

                response.sendRedirect(
                        "checkout.jsp?error=invalidBook"
                );

                return;

            } catch (SQLException e) {

                e.printStackTrace();

                response.sendRedirect(
                        "checkout.jsp?error=databaseError"
                );

                return;
            }
        }


        // =====================================================
        // DON'T CREATE EMPTY ORDER
        // =====================================================

        if (cart.isEmpty()) {

            response.sendRedirect(
                    "cart.jsp?error=emptyCart"
            );

            return;
        }


        int orderId = 0;


        // =====================================================
        // DATABASE TRANSACTION
        // =====================================================

        try (Connection connection =
                     DBConnection.getConnection()) {

            connection.setAutoCommit(false);

            try {

                // =================================================
                // 1. CALCULATE ORDER TOTAL
                // =================================================

                double orderTotal = 0;

                for (CartItem item : cart) {

                    orderTotal +=
                            item.getTotalPrice();
                }


                // =================================================
                // 2. CREATE MAIN ORDER
                // =================================================

                String orderSql =
                        "INSERT INTO orders " +
                        "(fullname, email, address, contact, " +
                        "payment, total) " +
                        "VALUES (?, ?, ?, ?, ?, ?)";


                try (PreparedStatement orderStatement =
                             connection.prepareStatement(
                                     orderSql,
                                     Statement.RETURN_GENERATED_KEYS)) {

                    orderStatement.setString(
                            1,
                            fullname
                    );

                    orderStatement.setString(
                            2,
                            email
                    );

                    orderStatement.setString(
                            3,
                            address
                    );

                    orderStatement.setString(
                            4,
                            contact
                    );

                    orderStatement.setString(
                            5,
                            payment
                    );

                    orderStatement.setDouble(
                            6,
                            orderTotal
                    );

                    orderStatement.executeUpdate();


                    // =================================================
                    // GET GENERATED ORDER ID
                    // =================================================

                    try (ResultSet resultSet =
                                 orderStatement.getGeneratedKeys()) {

                        if (resultSet.next()) {

                            orderId =
                                    resultSet.getInt(1);
                        }
                    }
                }


                // =================================================
                // 3. CREATE ORDER ITEMS
                // =================================================

                String itemSql =
                        "INSERT INTO order_items " +
                        "(order_id, book_id, seller_id, title, " +
                        "price, quantity, total) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?)";


                try (PreparedStatement itemStatement =
                             connection.prepareStatement(itemSql)) {


                    for (CartItem item : cart) {

                        int bookId =
                                item.getBookId();


                        // =========================================
                        // GET SELLER ID FROM BOOK
                        // =========================================

                        int sellerId =
                                getSellerId(
                                        connection,
                                        bookId
                                );


                        if (sellerId == -1) {

                            throw new SQLException(
                                    "Book not found: "
                                    + bookId
                            );
                        }


                        // =========================================
                        // SET ORDER ITEM VALUES
                        // =========================================

                        itemStatement.setInt(
                                1,
                                orderId
                        );

                        itemStatement.setInt(
                                2,
                                bookId
                        );

                        itemStatement.setInt(
                                3,
                                sellerId
                        );

                        itemStatement.setString(
                                4,
                                item.getTitle()
                        );

                        itemStatement.setDouble(
                                5,
                                item.getPrice()
                        );

                        itemStatement.setInt(
                                6,
                                item.getQuantity()
                        );

                        itemStatement.setDouble(
                                7,
                                item.getTotalPrice()
                        );

                        itemStatement.addBatch();
                    }


                    itemStatement.executeBatch();
                }


                // =================================================
                // 4. COMMIT
                // =================================================

                connection.commit();


                // =================================================
                // 5. CLEAR CART
                // =================================================

                session.removeAttribute("cart");


                // =================================================
                // 6. SUCCESS
                // =================================================

                response.sendRedirect(
                        "order-success.jsp?orderId="
                        + orderId
                );


            } catch (Exception e) {

                connection.rollback();

                throw e;
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "checkout.jsp?error=orderFailed"
            );
        }
    }


    // =========================================================
    // GET SELLER ID OF A BOOK
    // =========================================================

    private int getSellerId(
            Connection connection,
            int bookId)
            throws SQLException {

        String sql =
                "SELECT seller_id " +
                "FROM books " +
                "WHERE book_id = ?";


        try (PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setInt(
                    1,
                    bookId
            );


            try (ResultSet resultSet =
                         statement.executeQuery()) {

                if (resultSet.next()) {

                    return resultSet.getInt(
                            "seller_id"
                    );
                }
            }
        }


        return -1;
    }


    // =========================================================
    // GET BOOK FOR BUY NOW
    // =========================================================

    private CartItem getBookAsCartItem(
            int bookId)
            throws SQLException {

        String sql =
                "SELECT book_id, title, price " +
                "FROM books " +
                "WHERE book_id = ?";


        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement statement =
                    connection.prepareStatement(sql)
        ) {

            statement.setInt(
                    1,
                    bookId
            );


            try (
                ResultSet resultSet =
                        statement.executeQuery()
            ) {

                if (resultSet.next()) {

                    return new CartItem(
                            resultSet.getInt("book_id"),
                            resultSet.getString("title"),
                            resultSet.getDouble("price"),
                            1
                    );
                }
            }
        }


        return null;
    }
}