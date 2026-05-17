package com.coffeehouse.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.regex.Pattern;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    // Validation regex
    private static final String USERNAME_REGEX = "^(?=.*[A-Z])(?=.*[a-zA-Z0-9]).{3,50}$";
    private static final String PASSWORD_REGEX = "^(?=.*[a-zA-Z0-9])(?=.*[!@#$%^&*]).{8,15}$";
    private static final String PHONE_REGEX = "^[0-9]{10}$";

    // Database connection info
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE"; // Change as per your DB
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String country = request.getParameter("country");
        String[] flavorsArr = request.getParameterValues("flavors");
        String role = request.getParameter("role");

        String error = null;

        // Server-side validations
        if(username == null || username.isEmpty() || !Pattern.matches(USERNAME_REGEX, username)) {
            error = "Invalid username.";
        } else if(password == null || password.isEmpty() || !Pattern.matches(PASSWORD_REGEX, password)) {
            error = "Invalid password.";
        } else if(phone == null || phone.isEmpty() || !Pattern.matches(PHONE_REGEX, phone)) {
            error = "Invalid phone number.";
        } else if(gender == null || gender.isEmpty()) {
            error = "Gender is required.";
        } else if(address == null || address.isEmpty()) {
            error = "Address is required.";
        } else if(country == null || country.isEmpty()) {
            error = "Country is required.";
        } else if(flavorsArr == null || flavorsArr.length == 0) {
            error = "Select at least one flavor.";
        }

        if(error != null) {
            request.setAttribute("error", error);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String flavors = String.join(",", flavorsArr);

        // Ensure role is "user" if not admin session
        HttpSession session = request.getSession(false);
        String currentUserRole = (session != null) ? (String) session.getAttribute("role") : null;
        if(!"admin".equals(currentUserRole)) role = "user";

        // Store in database
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "INSERT INTO users (username, phone, password, gender, address, country, flavors, role, created_at) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, phone);
            ps.setString(3, password); // Ideally hash the password
            ps.setString(4, gender);
            ps.setString(5, address);
            ps.setString(6, country);
            ps.setString(7, flavors);
            ps.setString(8, role);

            int rows = ps.executeUpdate();
            ps.close();
            conn.close();

            if(rows > 0) {
                response.sendRedirect("login.jsp");
            } else {
                request.setAttribute("error", "Failed to register. Try again.");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
