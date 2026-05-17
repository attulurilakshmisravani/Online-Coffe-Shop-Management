<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Coffee</title>
<style>
body { font-family:'Segoe UI'; background:url('images/coff.jpg') no-repeat center center fixed; background-size:cover; display:flex; justify-content:center; align-items:center; min-height:100vh; }
.container { background:rgba(255,255,255,0.95); padding:40px; border-radius:15px; box-shadow:0 10px 25px rgba(0,0,0,0.2); width:400px; }
h2 { text-align:center; color:#6b3e2e; margin-bottom:20px; }
input, button { width:100%; padding:12px; margin:10px 0; border-radius:8px; box-sizing:border-box; }
input { border:1px solid #ccc; }
button { background:#6b3e2e; color:#fff; border:none; cursor:pointer; font-size:16px; }
button:hover { background:#8c5e4f; }
.error { color:red; text-align:center; }
.success { color:green; text-align:center; }
</style>
</head>
<body>
<div class="container">
<h2>Add Coffee</h2>

<% String msg = (String) request.getAttribute("msg");
   if(msg != null) { %>
<p class="<%= msg.startsWith("Error") ? "error" : "success" %>"><%= msg %></p>
<% } %>

<form action="AddCoffeeServlet" method="post" enctype="multipart/form-data">
<input type="text" name="name" placeholder="Coffee Name" required>
<input type="number" name="price" placeholder="Price" min="10" required>
<input type="file" name="image" accept="image/*" required>
<button type="submit">Add Coffee</button>
</form>
</div>
</body>
</html>
