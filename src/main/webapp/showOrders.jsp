<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    List<Map<String,Object>> orderList = new ArrayList<>();
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","sravani","sravani123");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM orders ORDER BY order_date DESC");
        while(rs.next()){
            Map<String,Object> order = new HashMap<>();
            order.put("id", rs.getInt("id"));
            order.put("user_name", rs.getString("user_name"));
            order.put("coffee_name", rs.getString("coffee_name"));
            order.put("quantity", rs.getInt("quantity"));
            order.put("total_price", rs.getDouble("total_price"));
            order.put("order_date", rs.getTimestamp("order_date"));
            order.put("status", rs.getString("status"));
            orderList.add(order);
        }
        rs.close(); stmt.close(); conn.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show Orders</title>
<style>
body {
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin:0; padding:0;
    background: url('images/orders-bg.jpg') no-repeat center center fixed;
    background-size: cover;
}
.container {
    width:95%;
    margin:50px auto;
    background: rgba(255,255,255,0.95);
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}
h2 {
    text-align:center;
    color:#6b3e2e;
    margin-bottom:20px;
}
table { width:100%; border-collapse: collapse; }
th, td { padding:12px; border:1px solid #ccc; text-align:center; }
th { background:#6b3e2e; color:white; }
a.btn { padding:5px 10px; border-radius:5px; text-decoration:none; color:white; margin:2px; }
a.complete { background:#28a745; }
a.complete:hover { background:#218838; }
a.cancel { background:#dc3545; }
a.cancel:hover { background:#c82333; }
</style>
</head>
<body>
<div class="container">
<h2>All User Orders</h2>
<table>
<tr>
<th>ID</th><th>User</th><th>Coffee</th><th>Qty</th><th>Total</th><th>Date</th><th>Status</th><th>Actions</th>
</tr>
<%
for(Map<String,Object> order : orderList){
%>
<tr>
<td><%=order.get("id")%></td>
<td><%=order.get("user_name")%></td>
<td><%=order.get("coffee_name")%></td>
<td><%=order.get("quantity")%></td>
<td>₹<%=order.get("total_price")%></td>
<td><%=order.get("order_date")%></td>
<td><%=order.get("status")%></td>
<td>
<%
    String status = (String) order.get("status");
    if(!"Completed".equals(status) && !"Cancelled".equals(status)){
%>
    <a class="btn complete" href="<%=request.getContextPath()%>/UpdateOrderStatusServlet?orderId=<%=order.get("id")%>&status=Completed">Complete</a>
    <a class="btn cancel" href="<%=request.getContextPath()%>/UpdateOrderStatusServlet?orderId=<%=order.get("id")%>&status=Cancelled" onclick="return confirm('Are you sure?');">Cancel</a>
<%
    } else {
%>
    -
<%
    }
%>
</td>
</tr>
<%
}
%>
</table>
</div>
</body>
</html>
