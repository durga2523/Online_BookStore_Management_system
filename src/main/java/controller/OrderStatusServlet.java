package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.DBConnection;

@WebServlet("/updateOrderStatus")
public class OrderStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdParam = request.getParameter("orderId");
        String bookIdParam = request.getParameter("bookId");
        String status = request.getParameter("status");

        // Check login
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Check data
        if (orderIdParam == null ||
            bookIdParam == null ||
            status == null) {

            response.sendRedirect("admin-orders.jsp?error=invalidData");
            return;
        }

        int orderId;
        int bookId;
        int sellerId;

        try {

            orderId = Integer.parseInt(orderIdParam);
            bookId = Integer.parseInt(bookIdParam);

            sellerId =
                ((Number) session.getAttribute("userId")).intValue();

        } catch (Exception e) {

            response.sendRedirect("admin-orders.jsp?error=invalidData");
            return;
        }


        /*
         * Update ONLY this particular book
         * belonging to this seller and order.
         */

        String sql =
            "UPDATE order_items " +
            "SET status=? " +
            "WHERE order_id=? " +
            "AND book_id=? " +
            "AND seller_id=?";


        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.setInt(3, bookId);
            ps.setInt(4, sellerId);

            int updated = ps.executeUpdate();


            if (updated > 0) {

                response.sendRedirect(
                    "order-details.jsp?orderId=" + orderId
                );

            } else {

                response.sendRedirect(
                    "order-details.jsp?orderId=" +
                    orderId +
                    "&error=notOwner"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "order-details.jsp?orderId=" +
                orderId +
                "&error=updateFailed"
            );
        }
    }
}