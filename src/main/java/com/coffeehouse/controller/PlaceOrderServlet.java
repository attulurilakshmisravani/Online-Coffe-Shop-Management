package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if(session == null || !"user".equals(session.getAttribute("role"))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String coffeeName = request.getParameter("coffee_name");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double total = price * quantity;
        String username = (String) session.getAttribute("username");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "INSERT INTO orders(username, coffee_name, quantity, total_price) VALUES(?,?,?,?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, coffeeName);
            ps.setInt(3, quantity);
            ps.setDouble(4, total);
            ps.executeUpdate();

            ps.close(); conn.close();
        } catch(Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("DisplayCoffeeServlet");
    }
}
