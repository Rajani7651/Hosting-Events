package com.mycompany.mavenproject2;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
//@WebServlet("/LoginServlet") 
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Database connection URL
            String url = "jdbc:mysql://localhost:3306/events_db";

            // Try to login
            try (Connection conn = DriverManager.getConnection(url, "root", "123456")) {
                String sql = "SELECT * FROM users WHERE email=? AND password=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, email);
                    ps.setString(2, password);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            // User found, create a session
                            HttpSession session = request.getSession();
                            session.setAttribute("username", rs.getString("username"));
                            session.setAttribute("email", rs.getString("email"));
                            session.setAttribute("age", rs.getInt("age"));
                            session.setAttribute("location", rs.getString("location"));

                            // Redirect to a user dashboard or welcome page
                            response.sendRedirect("index.jsp");
                        } else {
                            // Invalid login
                            response.getWriter().println("Invalid username or password.");
                        }
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
