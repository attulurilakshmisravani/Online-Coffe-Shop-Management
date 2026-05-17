package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/EditCoffeeServlet")
public class EditCoffeeServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int coffeeId = Integer.parseInt(request.getParameter("coffeeId"));
        Map<String,Object> coffee = new HashMap<>();
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM coffee WHERE id=?");
            ps.setInt(1, coffeeId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                coffee.put("id", rs.getInt("id"));
                coffee.put("name", rs.getString("name"));
                coffee.put("price", rs.getDouble("price"));
                coffee.put("image_url", rs.getString("image_url"));
            }
            rs.close(); ps.close(); conn.close();
        } catch(Exception e){ e.printStackTrace(); }
        request.setAttribute("coffee", coffee);
        request.getRequestDispatcher("/editCoffee.jsp").forward(request, response);
    }
}
