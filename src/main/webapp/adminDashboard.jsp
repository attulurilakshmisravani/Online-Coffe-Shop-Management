<%@ page session="true" %>
<%
    // Prevent caching
    response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
    response.setHeader("Pragma","no-cache");
    response.setDateHeader("Expires", 0);

    String role = (String) session.getAttribute("role");
    if(role == null || !role.equals("admin")) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | Coffee House</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
body {
    background: url('images/coff.jpg') no-repeat center center fixed;
    background-size: cover;
    display:flex; justify-content:center; align-items:center;
    min-height:100vh;
}
.dashboard {
    background: rgba(255,255,255,0.9);
    padding: 40px 30px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    text-align:center;
    width:450px;
}
h1 { color:#6b3e2e; margin-bottom:30px; font-size:28px; }
.links a {
    display:block;
    background:#6b3e2e;
    color:#fff;
    text-decoration:none;
    padding:15px;
    margin:10px 0;
    border-radius:10px;
    font-size:18px;
    transition: 0.3s;
}
.links a:hover {
    background:#8c5e4f;
    transform: translateY(-3px);
}
.logout {
    display:inline-block;
    margin-top:20px;
    padding:12px 25px;
    background:#ccc;
    color:#333;
    text-decoration:none;
    border-radius:8px;
    transition:0.3s;
}
.logout:hover { background:#bbb; }
@media(max-width:500px){.dashboard{width:90%;padding:30px 20px;}}
</style>
</head>
<body>
<div class="dashboard">
    <h1>Brewing happiness, one cup at a time.</h1>
    <div class="links">
        <a href="addCoffe.jsp">Add Coffee</a>
        <a href="searchCoffee.jsp">Search Coffee</a>
        <a href="updateCoffee.jsp">Update Coffee</a>
        <a href="displayCoffee.jsp">Display Coffee</a>
        <a href="showOrders.jsp">Show Orders</a>
    </div>
    <a href="LogoutServlet" class="logout">Logout</a>
</div>
</body>
</html>
