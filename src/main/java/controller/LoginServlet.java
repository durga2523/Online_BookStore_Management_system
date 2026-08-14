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
import javax.servlet.http.HttpSession;

import util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String LOGIN_SQL =
            "SELECT id, name, role FROM users WHERE email = ? AND password = ?";

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(LOGIN_SQL)) {

            preparedStatement.setString(1, email);
            preparedStatement.setString(2, password);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {

                if (resultSet.next()) {

                    HttpSession session = request.getSession();

                    
                    session.setAttribute(
                            "userId",
                            resultSet.getInt("id")
                    );
                    
                    session.setAttribute(
                            "username",
                            resultSet.getString("name")
                    );

                    session.setAttribute(
                            "role",
                            resultSet.getString("role")
                    );

                    String role = resultSet.getString("role");

                    if ("ADMIN".equalsIgnoreCase(role)) {
                        response.sendRedirect("admin.jsp");
                    } else {
                        response.sendRedirect("home.jsp");
                    }

                } else {
                    response.sendRedirect("login.jsp?error=wrongpass");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=exception");
        }
    }
}