<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Coffee Bliss ☕ | Online Coffee Shop</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<!-- CSS Styling -->
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}

body {
  background: linear-gradient(135deg, #2c1810, #6b3e2e);
  color: #fff;
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 80px;
  background: rgba(0, 0, 0, 0.3);
  position: fixed;
  width: 100%;
  top: 0;
  z-index: 10;
  backdrop-filter: blur(10px);
}

.logo {
  font-size: 1.8em;
  font-weight: 600;
  color: #ffcf9d;
  letter-spacing: 1px;
}

.nav-links a {
  color: #fff;
  margin-left: 30px;
  text-decoration: none;
  font-weight: 500;
  transition: 0.3s;
}

.nav-links a:hover {
  color: #ffcf9d;
}

.hero {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 120px 50px;
  text-align: center;
  background: url('images/coffee-bg.jpg') center/cover no-repeat;
  position: relative;
}

.hero::after {
  content: "";
  position: absolute;
  top: 0; left: 0;
  width: 100%; height: 100%;
  background-color: rgba(0,0,0,0.55);
}

.hero-content {
  position: relative;
  z-index: 1;
  max-width: 700px;
}

.hero h1 {
  font-size: 3.2em;
  margin-bottom: 20px;
  color: #ffcf9d;
}

.hero p {
  font-size: 1.2em;
  color: #f5e1c0;
  margin-bottom: 40px;
}

.btn {
  padding: 12px 30px;
  border: none;
  outline: none;
  background: #ffcf9d;
  color: #2c1810;
  border-radius: 30px;
  font-size: 1.1em;
  font-weight: 600;
  cursor: pointer;
  transition: 0.3s;
  margin: 0 10px;
}

.btn:hover {
  background: #f0b57a;
  transform: translateY(-2px);
}

footer {
  text-align: center;
  padding: 20px;
  background: rgba(0,0,0,0.2);
  font-size: 0.9em;
  letter-spacing: 0.5px;
}
</style>
</head>

<body>

<!-- Header -->
<header>
  <div class="logo">☕ Coffee Bliss</div>
  <div class="nav-links">
    <a href="index.jsp">Home</a>
    <a href="about.jsp">About</a>
    <a href="contact.jsp">Contact</a>
  </div>
</header>

<!-- Hero Section -->
<section class="hero">
  <div class="hero-content">
    <h1>Welcome to Coffee Bliss</h1>
    <p>Indulge in the aroma of freshly brewed coffee anytime, anywhere.  
       Taste happiness in every sip — made just for you!</p>

    <a href="login.jsp"><button class="btn">Login</button></a>
    <a href="register.jsp"><button class="btn">Sign Up</button></a>
  </div>
</section>

<!-- Footer -->
<footer>
  &copy; 2025 Coffee Bliss. All Rights Reserved. | Designed by Coffee Aficionado
</footer>

</body>
</html>
