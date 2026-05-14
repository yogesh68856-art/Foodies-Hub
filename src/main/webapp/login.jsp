<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - FoodiesHub</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; margin: 0; background: #f4f7f6; }
        header { background-color: #ff4757; color: white; padding: 15px 50px; display: flex; justify-content: space-between; align-items: center; }
        nav a { color: white; text-decoration: none; margin-left: 20px; font-weight: bold; }
        .login-box { width: 350px; background: white; margin: 80px auto; padding: 40px; border-radius: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); text-align: center; }
        input { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ddd; border-radius: 5px; box-sizing: border-box; }
        button { width: 100%; padding: 12px; background: #ff4757; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        .msg { font-size: 14px; margin-bottom: 15px; }
        .error { color: #ff4757; }
        .success { color: #28a745; }
    </style>
</head>
<body>

<header>
    <div style="font-size:24px; font-weight:bold;">FoodiesHub</div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="MenuServlet">Menu</a>
        <% if(session.getAttribute("user") != null) { %>
            <a href="LogoutServlet" style="background:white; color:#ff4757; padding:5px 10px; border-radius:5px;">Logout</a>
        <% } %>
    </nav>
</header>

<div class="login-box">
    <h2>Login</h2>

    <%
        String error = request.getParameter("error");
        String message = request.getParameter("message");

        if ("loginRequired".equals(message)) {
            out.print("<p class='msg error'>Please login to place your order.</p>");
        }
        if ("logoutSuccess".equals(message)) {
            out.print("<p class='msg success'>Logged out successfully!</p>");
        }
        if ("1".equals(error)) {
            out.print("<p class='msg error'>Invalid Email or Password!</p>");
        }
    %>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Email Address" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <p style="margin-top:20px; font-size:14px;">New here? <a href="register.jsp" style="color:#ff4757; text-decoration:none; font-weight:bold;">Create Account</a></p>
</div>

</body>
</html>