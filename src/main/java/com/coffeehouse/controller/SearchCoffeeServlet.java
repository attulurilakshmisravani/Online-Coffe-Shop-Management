package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/SearchCoffeeServlet")
public class SearchCoffeeServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String alpha = request.getParameter("alpha");
        if(alpha == null) alpha = "";

        String search = request.getParameter("search");
        if(search == null) search = "";

        List<Map<String, Object>> coffeeList = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql;
            if(!search.isEmpty()) {
                sql = "SELECT * FROM coffee WHERE UPPER(name) LIKE ? ORDER BY name ASC";
            } else if(!alpha.isEmpty()) {
                sql = "SELECT * FROM coffee WHERE UPPER(name) LIKE ? ORDER BY name ASC";
            } else {
                sql = "SELECT * FROM coffee ORDER BY name ASC";
            }

            PreparedStatement ps = conn.prepareStatement(sql);

            if(!search.isEmpty()) {
                ps.setString(1, "%" + search.toUpperCase() + "%");
            } else if(!alpha.isEmpty()) {
                ps.setString(1, alpha.toUpperCase() + "%");
            }

            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                Map<String, Object> coffee = new HashMap<>();
                coffee.put("id", rs.getInt("id"));
                coffee.put("name", rs.getString("name"));
                coffee.put("price", rs.getDouble("price"));
                coffee.put("image_url", rs.getString("image_url"));
                coffeeList.add(coffee);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("coffeeList", coffeeList);
        request.setAttribute("alpha", alpha);
        request.setAttribute("search", search);
        request.getRequestDispatcher("/searchCoffee.jsp").forward(request, response);
    }
}
