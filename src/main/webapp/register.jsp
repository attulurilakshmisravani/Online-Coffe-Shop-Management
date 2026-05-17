<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register | Coffee House</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: url('images/coffe.jpg') no-repeat center center fixed;
    background-size: cover;
    display:flex; justify-content:center; align-items:center; min-height:100vh;
}
.container {
    background: rgba(255,255,255,0.95);
    padding:40px 30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    width:400px;
}
h2 { text-align:center; color:#6b3e2e; margin-bottom:25px; font-size:28px; }
input, textarea, select {
    width:100%; padding:12px 10px; margin:8px 0 15px 0; border:1px solid #ccc; border-radius:8px;
    font-size:14px;
}
input:focus, textarea:focus, select:focus { border-color:#6b3e2e; outline:none; }
button {
    padding:12px; border-radius:8px; border:none; font-size:16px; cursor:pointer; transition:background 0.3s ease;
}
button.register { background:#6b3e2e; color:#fff; width:48%; }
button.register:hover { background:#8c5e4f; }
button.reset { background:#ccc; color:#333; width:48%; margin-left:4%; }
button.reset:hover { background:#bbb; }
.flavors { display:flex; flex-wrap:wrap; gap:10px; margin-bottom:15px; }
.flavors label { display:flex; align-items:center; gap:5px; background:#f7f7f7; padding:5px 10px; border-radius:6px; border:1px solid #ddd; font-size:14px; }
.error { color:red; font-size:0.9em; text-align:center; margin-bottom:10px; }
@media (max-width:450px){
    .container{width:90%;padding:30px 20px;}
    button.register,button.reset{width:100%; margin-left:0; margin-top:10px;}
}
</style>
<script>
function validateForm() {
    const flavors = document.querySelectorAll('input[name="flavors"]:checked');
    if(flavors.length===0){ alert("Please select at least one flavor."); return false; }
    return true;
}
function resetForm(){ document.querySelector('form').reset(); }
</script>
</head>
<body>
<div class="container">
<h2>Register</h2>

<% String error = (String) request.getAttribute("error");
   if(error != null){ %>
    <p class="error"><%= error %></p>
<% } %>

<form action="RegisterServlet" method="post" onsubmit="return validateForm()">
    <input type="text" name="username" placeholder="Username" required>
    <input type="tel" name="phone" placeholder="Phone (10 digits)" maxlength="10" required>
    <input type="password" name="password" placeholder="Password" required>

    <label>Gender:</label>
    <select name="gender" required>
        <option value="">Select Gender</option>
        <option>Male</option>
        <option>Female</option>
        <option>Others</option>
    </select>

    <textarea name="address" placeholder="Address" rows="3" required></textarea>

    <label>Country:</label>
    <select name="country" required>
        <option value="">Select Country</option>
        <option>India</option>
        <option>USA</option>
        <option>UK</option>
        <option>Canada</option>
        <option>Australia</option>
    </select>

    <label>Favorite Flavors (choose at least one):</label>
    <div class="flavors">
        <label><input type="checkbox" name="flavors" value="Espresso"> Espresso</label>
        <label><input type="checkbox" name="flavors" value="Cappuccino"> Cappuccino</label>
        <label><input type="checkbox" name="flavors" value="Latte"> Latte</label>
        <label><input type="checkbox" name="flavors" value="Mocha"> Mocha</label>
    </div>

    <!-- Role selection only for admin -->
    <%
        String currentUserRole = (String) session.getAttribute("role");
    %>
    <label>Role:</label>
    <select name="role" <%= (currentUserRole != null && currentUserRole.equals("admin")) ? "" : "disabled" %>>
        <option value="user">User</option>
        <% if(currentUserRole != null && currentUserRole.equals("admin")) { %>
            <option value="admin">Admin</option>
        <% } %>
    </select>

    <div style="display:flex; justify-content:space-between;">
        <button type="submit" class="register">Register</button>
        <button type="button" class="reset" onclick="resetForm()">Reset</button>
    </div>
</form>
</div>
</body>
</html>
