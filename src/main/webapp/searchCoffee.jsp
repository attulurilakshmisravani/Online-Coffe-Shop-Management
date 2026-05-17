<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>
<%
    List<Map<String, Object>> coffeeList = (List<Map<String,Object>>) request.getAttribute("coffeeList");
    String alpha = (String) request.getAttribute("alpha");
    String search = (String) request.getAttribute("search");
    if(alpha == null) alpha = "";
    if(search == null) search = "";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Coffees</title>
<style>
body {
    font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin:0; padding:0;
    background:url('images/coff.jpg') no-repeat center center fixed;
    background-size:cover;
}
h1 { text-align:center; color:#964B00; padding:30px 0; text-shadow:2px2px4px #000; }

.search-bar { text-align:center; margin-bottom:15px; }
.search-bar form { display:inline-block; }
.search-bar input[type="text"] {
    padding:8px 12px; width:250px; border-radius:5px; border:1px solid #ccc;
    font-size:16px;
}
.search-bar button {
    padding:8px 12px; border:none; border-radius:5px; background:#6b3e2e; color:#fff; cursor:pointer;
}
.search-bar button:hover { background:#8c5e4f; }

.alphabet { text-align:center; margin-bottom:20px; }
.alphabet a {
    color:white; margin:0 5px; font-weight:bold; text-decoration:none; font-size:16px;
}
.alphabet a:hover, .alphabet a.selected { color:#ffd700; }

.coffee-container { display:flex; flex-wrap:wrap; justify-content:center; gap:20px; padding:20px; }

.coffee-card {
    background:rgba(255,255,255,0.95); border-radius:15px;
    overflow:hidden; width:250px; box-shadow:0 8px 16px rgba(0,0,0,0.3);
    text-align:center; transition: transform 0.3s; display:flex; flex-direction:column; justify-content:space-between;
}

.coffee-card:hover { transform:scale(1.05); }
.coffee-card img { width:100%; height:180px; object-fit:cover; }
.coffee-card h2 { margin:10px 0; font-size:22px; color:#333; }
.coffee-card p { color:#555; font-size:16px; }
.coffee-card .btn-container { display:flex; justify-content:center; gap:10px; padding:10px 0; }
.coffee-card .btn { padding:8px 12px; background:#6b3e2e; color:#fff; border:none; border-radius:5px; cursor:pointer; }
.coffee-card .btn:hover { background:#8c5e4f; }

@media(max-width:768px) { .coffee-card { width:45%; } }
@media(max-width:480px) { .coffee-card { width:90%; } }
</style>
</head>
<body>
<h1>Search Coffees</h1>

<div class="search-bar">
    <form action="<%=request.getContextPath()%>/SearchCoffeeServlet" method="get">
        <input type="text" name="search" placeholder="Search coffee..." value="<%=search%>">
        <button type="submit">Search</button>
    </form>
</div>

<div class="alphabet">
<%
    String contextPath = request.getContextPath();
    for(char c='A'; c<='Z'; c++){
        String cls = alpha.equalsIgnoreCase(String.valueOf(c)) ? "selected" : "";
%>
    <a href="<%=contextPath%>/SearchCoffeeServlet?alpha=<%=c%>" class="<%=cls%>"><%=c%></a>
<%
    }
%>
<a href="<%=contextPath%>/SearchCoffeeServlet" class="<%= alpha.isEmpty() && search.isEmpty() ? "selected" : "" %>">All</a>
</div>

<div class="coffee-container">
<%
    if(coffeeList != null && !coffeeList.isEmpty()) {
        for(Map<String,Object> c : coffeeList) {
            int id = (Integer)c.get("id");
            String name = (String)c.get("name");
            double price = (Double)c.get("price");
            String image = (String)c.get("image_url");
%>
    <div class="coffee-card">
        <img src="<%=contextPath%>/images/<%=image%>" alt="<%=name%>">
        <h2><%=name%></h2>
        <p>Price: ₹<%=price%></p>
        <div class="btn-container">
            <form action="<%=contextPath%>/BuyNowServlet" method="post" style="display:inline;">
                <input type="hidden" name="coffeeId" value="<%=id%>">
                <button type="submit" class="btn">Buy Now</button>
            </form>
            <form action="<%=contextPath%>/AddToCartServlet" method="post" style="display:inline;">
                <input type="hidden" name="coffeeId" value="<%=id%>">
                <button type="submit" class="btn">Add to Cart</button>
            </form>
        </div>
    </div>
<%
        }
    } else {
%>
<p style="color:white; text-align:center; width:100%;">No coffees found.</p>
<%
    }
%>
</div>
</body>
</html>
