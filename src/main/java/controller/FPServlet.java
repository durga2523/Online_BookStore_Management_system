package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnection;

@WebServlet("/FPServlet")
public class FPServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        String sql =
                "SELECT * FROM users WHERE email = ?";


        try (
            Connection connection =
                    DBConnection.getConnection();

            PreparedStatement preparedStatement =
                    connection.prepareStatement(sql)
        ) {

            preparedStatement.setString(
                    1,
                    email
            );


            try (
                ResultSet resultSet =
                        preparedStatement.executeQuery()
            ) {

                if (resultSet.next()) {

                    response.sendRedirect(
                            "reset-password.jsp?email=" + email
                    );

                } else {

                    response.sendRedirect(
                            "forgot-password.jsp?msg=No account found with this email."
                    );
                }
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "forgot-password.jsp?msg=Something went wrong."
            );
        }
    }
}