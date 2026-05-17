<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Coffee House | Contact Us</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }

body {
  min-height:100vh;
  background:url('https://thumbs.dreamstime.com/b/coffee-background-space-text-85121087.jpg');
  color:#fff;
}

.container {
  width:80%;
  margin:50px auto;
  padding:30px;
  background:rgba(44,44,44,0.85);
  border-radius:15px;
  box-shadow:0 8px 25px rgba(0,0,0,0.3);
}

h1, h2 { text-align:center; color:#f5e1c0; margin-bottom:20px; }

form {
  display:flex;
  flex-direction:column;
  gap:15px;
}

input, textarea {
  padding:10px;
  border:none;
  border-radius:5px;
  font-size:1em;
  outline:none;
}

textarea { resize:none; height:120px; }

button {
  padding:10px;
  background:#f5e1c0;
  color:#3b2418;
  border:none;
  border-radius:5px;
  font-weight:600;
  cursor:pointer;
  transition:0.3s;
}

button:hover { background:#ffcf9d; }

p { text-align:center; margin-top:15px; }
</style>
</head>

<body>
<div class="container">
    <h1>Contact Us</h1>
    <form action="ContactServlet" method="post">
        <input type="text" name="name" placeholder="Your Name" required>
        <input type="email" name="email" placeholder="Your Email" required>
        <input type="text" name="subject" placeholder="Subject" required>
        <textarea name="message" placeholder="Your Message" required></textarea>
        <button type="submit">Send Message</button>
    </form>
</div>
</body>
</html>
