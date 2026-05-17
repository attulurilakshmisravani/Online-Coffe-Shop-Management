<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<%
    Map<String,Object> coffee = (Map<String,Object>) request.getAttribute("coffee");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Coffee</title>
<style>
body { font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f2f2f2; padding:50px; }
.container { background:white; padding:30px; width:400px; margin:auto; border-radius:15px; box-shadow:0 5px 15px rgba(0,0,0,0.3);}
h2 { text-align:center; color:#6b3e2e; }
input { width:100%; padding:12px; margin:10px 0; border-radius:8px; border:1px solid #ccc; font-size:14px; }
button { width:100%; padding:12px; border:none; border-radius:8px; background:#6b3e2e; color:white; font-size:16px; cursor:pointer; }
button:hover { background:#8c5e4f; }
</style>
</head>
<body>
<div class="container">
<h2>Edit Coffee</h2>
<form action="<%=request.getContextPath()%>/UpdateCoffeeServlet" method="post">
    <input type="hidden" name="id" value="<%=coffee.get("id")%>">
    <input type="text" name="name" value="<%=coffee.get("name")%>" placeholder="Coffee Name" required>
    <input type="number" name="price" value="<%=coffee.get("price")%>" placeholder="Price" min="10" required>
    <input type="text" name="image_url" value="<%=coffee.get("image_url")%>" placeholder="Image URL" required>
    <button type="submit">Update Coffee</button>
</form>
</div>
</body>
</html>
