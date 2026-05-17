<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | Coffee House</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body {
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background:url('images/coffe.jpg') no-repeat center center fixed;
    background-size:cover;
    display:flex; justify-content:center; align-items:center; min-height:100vh;
}
.container {
    background:rgba(255,255,255,0.95);
    padding:40px 30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    width:350px;
}
h2 { text-align:center; color:#6b3e2e; margin-bottom:25px; font-size:28px; }
input { width:100%; padding:12px 10px; margin:10px 0; border:1px solid #ccc; border-radius:8px; font-size:14px; }
input:focus { border-color:#6b3e2e; outline:none; }
button { padding:12px; border-radius:8px; border:none; font-size:16px; cursor:pointer; margin-top:10px; width:48%; transition:background 0.3s ease; }
button.login { background:#6b3e2e; color:#fff; }
button.login:hover { background:#8c5e4f; }
button.reset { background:#ccc; color:#333; margin-left:4%; }
button.reset:hover { background:#bbb; }
.error { color:red; font-size:0.9em; text-align:center; margin-bottom:10px; }
.register-link { display:block; text-align:center; margin-top:15px; color:#6b3e2e; text-decoration:none; }
.register-link:hover { text-decoration:underline; }
@media(max-width:400px){.container{width:90%;padding:30px 20px;} button.login,button.reset{width:100%; margin-left:0; margin-top:10px;}}
</style>
<script>
function resetForm(){ document.querySelector('form').reset(); }
</script>
</head>
<body>
<div class="container">
<h2>Login</h2>

<% String error = (String) request.getAttribute("error");
   if(error != null){ %>
    <p class="error"><%= error %></p>
<% } %>

<form action="LoginServlet" method="post">
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <div style="display:flex; justify-content:space-between;">
        <button type="submit" class="login">Login</button>
        <button type="button" class="reset" onclick="resetForm()">Reset</button>
    </div>
</form>
<a href="register.jsp" class="register-link">Don't have an account? Register</a>
</div>
</body>
</html>
