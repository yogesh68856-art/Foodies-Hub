<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout - FoodExpress</title>
</head>

<body style="font-family: Arial; background-color:#f4f4f4;">

    <!-- Navigation -->
    <div style="background:#333; padding:10px; text-align:center;">
        <a href="index.jsp" style="color:white; margin:0 15px;">Home</a>
        <a href="MenuServlet" style="color:white; margin:0 15px;">Menu</a>
        <a href="cart.jsp" style="color:white; margin:0 15px;">Cart</a>
    </div>

    <div style="width:400px; margin:60px auto; background:white; padding:30px; border-radius:8px; box-shadow:0 0 10px #ccc;">

        <h2 style="text-align:center;">🧾 Checkout</h2>
        <hr><br>

        <form action="OrderServlet" method="post">

            <label><b>Full Name</b></label><br>
            <input type="text" name="name" required 
                   style="width:100%; padding:8px;"><br><br>

            <label><b>Phone Number</b></label><br>
            <input type="text" name="phone" required 
                   style="width:100%; padding:8px;"><br><br>

            <label><b>Delivery Address</b></label><br>
            <textarea name="address" required 
                      style="width:100%; padding:8px;"></textarea><br><br>

            <button type="submit" 
                    style="width:100%; padding:10px; background:green; color:white; border:none; font-size:16px;">
                Place Order
            </button>

        </form>

        <br>
        <div style="text-align:center;">
            <a href="cart.jsp">⬅ Back to Cart</a>
        </div>

    </div>

</body>
</html>