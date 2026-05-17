package com.coffeehouse.controller;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.sql.*;

@WebServlet("/AddCoffeeServlet")
@MultipartConfig(fileSizeThreshold = 1024*1024*1, maxFileSize = 1024*1024*5, maxRequestSize = 1024*1024*10)
public class AddCoffeeServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "sravani";
    private static final String DB_PASSWORD = "sravani123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        Part imagePart = request.getPart("image");

        if(name == null || name.isEmpty() || priceStr == null || priceStr.isEmpty() ||
           imagePart == null || imagePart.getSubmittedFileName().isEmpty()) {

            request.setAttribute("msg", "Error: All fields are required.");
            request.getRequestDispatcher("/addCoffe.jsp").forward(request, response);
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            String fileName = Paths.get(imagePart.getSubmittedFileName()).getFileName().toString();

            String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
            File uploadDir = new File(uploadPath);
            if(!uploadDir.exists()) uploadDir.mkdirs();

            Files.copy(imagePart.getInputStream(),
                       Paths.get(uploadPath + File.separator + fileName),
                       StandardCopyOption.REPLACE_EXISTING);

            Class.forName("oracle.jdbc.driver.OracleDriver");
            try(Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                String sql = "INSERT INTO coffee (id, name, price, image_url) VALUES (coffee_seq.NEXTVAL, ?, ?, ?)";
                try(PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, name);
                    ps.setDouble(2, price);
                    ps.setString(3, fileName);
                    int rows = ps.executeUpdate();
                    request.setAttribute("msg", rows > 0 ? "Coffee added successfully!" : "Error adding coffee.");
                }
            }

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        request.getRequestDispatcher("/addCoffe.jsp").forward(request, response);
    }
}
