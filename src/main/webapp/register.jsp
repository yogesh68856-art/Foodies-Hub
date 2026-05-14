<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - FoodiesHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background: #f4f7f6; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .box { background: white; padding: 40px; border-radius: 12px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); width: 400px; }
        h2 { text-align: center; margin-bottom: 20px; color: #333; }
        input, select { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 5px; }
        .btn { background: #ff4757; color: white; border: none; padding: 12px; width: 100%; border-radius: 5px; font-weight: 600; cursor: pointer; }
        #adminKeyDiv { display: none; margin-top: 5px; }
    </style>
    <script>
        function checkRole() {
            var role = document.getElementById("roleSelect").value;
            document.getElementById("adminKeyDiv").style.display = (role === 'admin') ? 'block' : 'none';
        }
    </script>
</head>
<body>
    <div class="box">
        <h2>Create Account</h2>
        <form action="RegisterServlet" method="post">
            <input type="text" name="name" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="text" name="mobile" placeholder="Mobile" required>
            
            <select name="role" id="roleSelect" onchange="checkRole()">
                <option value="customer">Customer</option>
                <option value="admin">Admin</option>
            </select>

            <div id="adminKeyDiv">
                <input type="password" name="adminKey" placeholder="Admin Secret Key">
            </div>

            <button type="submit" class="btn">Register</button>
        </form>
        <p style="text-align:center; margin-top:15px; font-size:14px;">
            Already have an account? <a href="login.jsp" style="color:#ff4757; text-decoration:none;">Login</a>
        </p>
    </div>
</body>
</html>