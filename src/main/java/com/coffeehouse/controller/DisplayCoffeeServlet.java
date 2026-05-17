package com.coffeehouse.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/displayCoffee")
public class DisplayCoffeeServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        res.setContentType("text/html;charset=UTF-8");
        PrintWriter out = res.getWriter();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM coffee ORDER BY created_at DESC");

            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Coffee Menu</title>");
            out.println("<style>");
            out.println("body { font-family:'Segoe UI'; background:url('images/menu-bg.jpg') no-repeat center center fixed; background-size:cover; margin:0; padding:0; }");
            out.println("h1 { text-align:center; color:white; padding:30px 0; text-shadow:2px2px4px #000; }");
            out.println(".coffee-container { display:flex; flex-wrap:wrap; justify-content:center; gap:20px; padding:20px; }");
            out.println(".coffee-card { background:rgba(255,255,255,0.9); border-radius:15px; overflow:hidden; width:250px; box-shadow:0 8px 16px rgba(0,0,0,0.3); text-align:center; }");
            out.println(".coffee-card img { width:100%; height:180px; object-fit:cover; }");
            out.println(".coffee-card h2 { margin:10px 0; font-size:22px; color:#333; }");
            out.println(".coffee-card p { color:#555; font-size:16px; }");
            out.println("</style>");
            out.println("</head><body>");
            out.println("<h1>Our Coffee Menu</h1>");
            out.println("<div class='coffee-container'>");

            boolean hasData = false;

            while (rs.next()) {
                hasData = true;
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                String image = rs.getString("image_url");

                out.println("<div class='coffee-card'>");
                out.println("<img src='images/" + image + "' alt='" + name + "'>");
                out.println("<h2>" + name + "</h2>");
                out.println("<p>Price: ₹" + price + "</p>");
                out.println("</div>");
            }

            if (!hasData) {
                out.println("<p style='color:white; text-align:center; width:100%;'>No coffees available.</p>");
            }

            out.println("</div></body></html>");
            con.close();

        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
        }
    }
}