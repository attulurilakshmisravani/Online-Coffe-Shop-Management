<%@ page session="true" contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    String username = (String) session.getAttribute("username");
    if(username == null){
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String,Object>> orderList = new ArrayList<>();
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","sravani","sravani123");
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM orders WHERE user_name=? ORDER BY order_date DESC");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        while(rs.next()){
            Map<String,Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("coffee_name", rs.getString("coffee_name"));
            order.put("quantity", rs.getInt("quantity"));
            order.put("total_price", rs.getDouble("total_price"));
            order.put("order_date", rs.getTimestamp("order_date"));
            order.put("status", rs.getString("status"));
            orderList.add(order);
        }
        rs.close(); ps.close(); conn.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>
<style>
body { font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
       margin:0; padding:0;
       background:url('images/user-orders-bg.jpg') no-repeat center center fixed;
       background-size:cover; }
.container {
    width:90%; margin:50px auto;
    background: rgba(255,255,255,0.95); padding:30px;
    border-radius:15px; box-shadow:0 10px 25px rgba(0,0,0,0.3);
}
h2 { text-align:center; color:#6b3e2e; margin-bottom:20px; }
table { width:100%; border-collapse: collapse; }
th, td { padding:12px; border:1px solid #ccc; text-align:center; }
th { background:#6b3e2e; color:white; }
.status-pending { color:orange; font-weight:bold; }
.status-completed { color:green; font-weight:bold; }
.status-cancelled { color:red; font-weight:bold; }
@media(max-width:768px){ table, td, th { font-size:14px; } }
</style>
</head>
<body>
<div class="container">
<h2>My Orders</h2>
<table>
<tr>
<th>ID</th><th>Coffee</th><th>Quantity</th><th>Total Price</th><th>Order Date</th><th>Status</th>
</tr>
<%
for(Map<String,Object> order : orderList){
    String status = (String) order.get("status");
%>
<tr>
<td><%=order.get("id")%></td>
<td><%=order.get("coffee_name")%></td>
<td><%=order.get("quantity")%></td>
<td>₹<%=order.get("total_price")%></td>
<td><%=order.get("order_date")%></td>
<td class="<%= "Pending".equals(status) ? "status-pending" : "Completed".equals(status) ? "status-completed" : "status-cancelled" %>"><%=status%></td>
</tr>
<%
}
if(orderList.isEmpty()){
%>
<tr><td colspan="6" style="text-align:center;">No orders found.</td></tr>
<%
}
%>
</table>
</div>
</body>
</html>
