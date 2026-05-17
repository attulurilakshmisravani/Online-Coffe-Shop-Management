package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateCoffeeServlet")
public class UpdateCoffeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        String imageUrl = request.getParameter("image_url");

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","sravani","sravani123");
            PreparedStatement ps = conn.prepareStatement("UPDATE coffee SET name=?, price=?, image_url=? WHERE id=?");
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setString(3, imageUrl);
            ps.setInt(4, id);
            ps.executeUpdate();
            ps.close(); conn.close();
        } catch(Exception e){ e.printStackTrace(); }

        response.sendRedirect(request.getContextPath()+"/updateCoffee.jsp");
    }
}
