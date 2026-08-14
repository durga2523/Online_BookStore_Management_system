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

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");


        // Check whether both passwords match

        if (!newPassword.equals(confirmPassword)) {

            response.sendRedirect(
                    "reset-password.jsp?email=" + email
                    + "&msg=Passwords do not match!"
            );

            return;
        }


        String sql =
                "UPDATE users SET password = ? WHERE email = ?";


        // Use centralized DBConnection

        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement preparedStatement =
                    connection.prepareStatement(sql)
        ) {

            preparedStatement.setString(
                    1,
                    newPassword
            );

            preparedStatement.setString(
                    2,
                    email
            );


            int rows =
                    preparedStatement.executeUpdate();


            if (rows > 0) {

                response.sendRedirect(
                        "login.jsp?success=Password updated successfully! Please login."
                );

            } else {

                response.sendRedirect(
                        "reset-password.jsp?email=" + email
                        + "&msg=Error updating password."
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "reset-password.jsp?email=" + email
                    + "&msg=Something went wrong."
            );
        }
    }
}