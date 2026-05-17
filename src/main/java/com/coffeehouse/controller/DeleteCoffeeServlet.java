package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/DeleteCoffeeServlet")
public class DeleteCoffeeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int coffeeId = Integer.parseInt(request.getParameter("coffeeId"));
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","sravani","sravani123");
            PreparedStatement ps = conn.prepareStatement("DELETE FROM coffee WHERE id=?");
            ps.setInt(1, coffeeId);
            ps.executeUpdate();
            ps.close(); conn.close();
        } catch(Exception e){ e.printStackTrace(); }
        response.sendRedirect(request.getContextPath()+"/updateCoffee.jsp");
    }
}
