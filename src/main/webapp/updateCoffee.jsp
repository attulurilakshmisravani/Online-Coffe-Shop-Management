<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>
<%
    List<Map<String,Object>> coffeeList = new ArrayList<>();
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","sravani","sravani123");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM coffee ORDER BY created_at DESC");
        while(rs.next()){
            Map<String,Object> c = new HashMap<>();
            c.put("id", rs.getInt("id"));
            c.put("name", rs.getString("name"));
            c.put("price", rs.getDouble("price"));
            c.put("image_url", rs.getString("image_url"));
            coffeeList.add(c);
        }
        rs.close(); stmt.close(); conn.close();
    } catch(Exception e){ e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Coffees</title>
<style>
body {
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin:0; padding:0;
    background: url('images/coff.jpg') no-repeat center center fixed;
    background-size: cover;
}
.container {
    width:90%;
    margin:50px auto;
    background: rgba(255,255,255,0.95); /* semi-transparent background */
    padding:30px;
    border-radius:15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
}
h2 {
    text-align:center;
    color:#6b3e2e;
    margin-bottom:20px;
}
table {
    width:100%;
    border-collapse: collapse;
}
th, td {
    padding:12px;
    border:1px solid #ccc;
    text-align:center;
}
th {
    background:#6b3e2e;
    color:white;
}
a.btn {
    padding:6px 12px;
    border-radius:5px;
    text-decoration:none;
    color:white;
}
a.edit { background:#28a745; }
a.edit:hover { background:#218838; }
a.delete { background:#dc3545; }
a.delete:hover { background:#c82333; }
img { border-radius:8px; }
@media(max-width:768px){ table, td, th { font-size:14px; } }
</style>
</head>
<body>
<div class="container">
<h2>Update Coffees</h2>
<table>
<tr>
<th>ID</th><th>Name</th><th>Price</th><th>Image</th><th>Actions</th>
</tr>
<%
for(Map<String,Object> c : coffeeList){
%>
<tr>
<td><%=c.get("id")%></td>
<td><%=c.get("name")%></td>
<td>₹<%=c.get("price")%></td>
<td><img src="<%=request.getContextPath()%>/images/<%=c.get("image_url")%>" width="80"/></td>
<td>
    <a class="btn edit" href="<%=request.getContextPath()%>/EditCoffeeServlet?coffeeId=<%=c.get("id")%>">Edit</a>
    <a class="btn delete" href="<%=request.getContextPath()%>/DeleteCoffeeServlet?coffeeId=<%=c.get("id")%>" onclick="return confirm('Are you sure?');">Delete</a>
</td>
</tr>
<%
}
%>
</table>
</div>
</body>
</html>
