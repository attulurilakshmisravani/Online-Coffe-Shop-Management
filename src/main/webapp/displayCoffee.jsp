<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%
    // DB connection
    String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    String DB_USER = "sravani";
    String DB_PASSWORD = "sravani123";

    ResultSet rs = null;
    Connection conn = null;
    Statement stmt = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT * FROM coffee ORDER BY created_at DESC");
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Our Coffee Menu</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0; padding: 0;
    background: url('images/coff.jpg') no-repeat center center fixed;
    background-size: cover;
}
h1 {
    text-align: center; color:#964B00;
    padding: 30px 0;
    text-shadow: 2px 2px 4px #000;
}

.coffee-container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 20px;
    padding: 20px;
}

.coffee-card {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 15px;
    overflow: hidden;
    width: 250px;
    box-shadow: 0 8px 16px rgba(0,0,0,0.3);
    text-align: center;
    transition: transform 0.3s;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.coffee-card:hover { transform: scale(1.05); }

.coffee-card img { width: 100%; height: 180px; object-fit: cover; }

.coffee-card h2 { margin: 10px 0; font-size: 22px; color: #333; }
.coffee-card p { color: #555; font-size: 16px; }

.coffee-card .btn-container {
    display: flex;
    justify-content: center;
    gap: 10px;
    padding: 10px 0;
}

.coffee-card .btn {
    padding: 8px 12px;
    background: #6b3e2e;
    color: #fff;
    border: none;
    border-radius: 5px;
    text-decoration: none;
    font-size: 14px;
    cursor: pointer;
}

.coffee-card .btn:hover { background: #8c5e4f; }

@media(max-width: 768px) { .coffee-card { width: 45%; } }
@media(max-width: 480px) { .coffee-card { width: 90%; } }
</style>
</head>
<body>
<h1>Our Coffee Menu</h1>

<div class="coffee-container">
<%
    try {
        if(rs != null && rs.isBeforeFirst()) {
            while(rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                String image = rs.getString("image_url");
%>
    <div class="coffee-card">
        <img src="images/<%= image %>" alt="<%= name %>">
        <h2><%= name %></h2>
        <p>Price: ₹<%= price %></p>
        <div class="btn-container">
            <form action="BuyNowServlet" method="post" style="display:inline;">
                <input type="hidden" name="coffeeId" value="<%= id %>">
                <button type="submit" class="btn">Buy Now</button>
            </form>
            <form action="AddToCartServlet" method="post" style="display:inline;">
                <input type="hidden" name="coffeeId" value="<%= id %>">
                <button type="submit" class="btn">Add to Cart</button>
            </form>
        </div>
    </div>
<%
            }
        } else {
%>
<p style="color:white; text-align:center; width:100%;">No coffees available.</p>
<%
        }
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
%>
</div>
</body>
</html>