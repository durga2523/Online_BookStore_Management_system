package controller;

import model.CartItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import util.DBConnection;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        @SuppressWarnings("unchecked")
        List<CartItem> cart =
                (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        String action = request.getParameter("action");


        try {

            // =================================================
            // ADD TO CART
            // =================================================

            if ("add".equals(action)) {

                int bookId =
                        Integer.parseInt(
                                request.getParameter("bookId")
                        );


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


                            boolean found = false;


                            for (CartItem item : cart) {

                                if (item.getBookId() == bookId) {

                                    item.setQuantity(
                                            item.getQuantity() + 1
                                    );

                                    found = true;

                                    break;
                                }
                            }


                            if (!found) {

                                cart.add(
                                    new CartItem(
                                        bookId,
                                        title,
                                        price,
                                        1
                                    )
                                );
                            }
                        }
                    }
                }


                session.setAttribute(
                        "cart",
                        cart
                );


                // Go back to same page

                String referer =
                        request.getHeader("Referer");

                if (referer != null &&
                    !referer.isEmpty()) {

                    response.sendRedirect(referer);

                } else {

                    response.sendRedirect("books.jsp");
                }

                return;
            }


            // =================================================
            // REMOVE FROM CART
            // =================================================

            else if ("remove".equals(action)) {

                int bookId =
                        Integer.parseInt(
                                request.getParameter("bookId")
                        );


                cart.removeIf(
                        item ->
                            item.getBookId() == bookId
                );


                session.setAttribute(
                        "cart",
                        cart
                );


                response.sendRedirect(
                        "cart.jsp"
                );

                return;
            }


            // =================================================
            // CLEAR CART
            // =================================================

            else if ("clear".equals(action)) {

                cart.clear();


                session.setAttribute(
                        "cart",
                        cart
                );


                response.sendRedirect(
                        "cart.jsp"
                );

                return;
            }


        } catch (Exception e) {

            e.printStackTrace();
        }


        // =====================================================
        // FALLBACK
        // =====================================================

        session.setAttribute(
                "cart",
                cart
        );

        response.sendRedirect(
                "cart.jsp"
        );
    }
}