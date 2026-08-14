package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnection;

/**
 * Servlet implementation class ContactServlet
 */
@WebServlet("/contact")
public class ContactServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String name =
                request.getParameter("name");

        String email =
                request.getParameter("email");

        String message =
                request.getParameter("message");


        String sql =
                "INSERT INTO contact_messages " +
                "(name, email, message) " +
                "VALUES (?, ?, ?)";


        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);


            int rows =
                    ps.executeUpdate();


            if (rows > 0) {

                request.setAttribute(
                        "successMsg",
                        "📚 Thank you for contacting us! We’ll reply soon."
                );

            } else {

                request.setAttribute(
                        "errorMsg",
                        "❌ Something went wrong. Please try again."
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMsg",
                    "⚠️ Error: " + e.getMessage()
            );
        }


        // Forward back to contact.jsp

        request.getRequestDispatcher(
                "contact.jsp"
        ).forward(request, response);
    }
}