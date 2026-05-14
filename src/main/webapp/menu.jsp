<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.CartItem" %> 

<!DOCTYPE html>
<html>
<head>
    <title>Menu - FoodiesHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        
        /* Background Sundar banane ke liye Gradient */
        body { 
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); 
            min-height: 100vh;
            color: #2d3436; 
        }
        
        header { 
            background: #ff4757; 
            padding: 15px 8%; 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            color: white; 
            position: sticky; 
            top: 0; 
            z-index: 1000; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.1); 
        }
        
        /* Glassmorphism Cart Bar */
        .cart-status { 
            background: rgba(47, 53, 66, 0.8); 
            backdrop-filter: blur(10px);
            color: white; 
            padding: 12px 8%; 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            position: sticky; 
            top: 60px; 
            z-index: 999; 
        }
        
        .btn-checkout { 
            background: #2ecc71; 
            color: white; 
            text-decoration: none; 
            padding: 10px 25px; 
            border-radius: 50px; 
            font-weight: 700; 
            font-size: 14px; 
            transition: 0.3s; 
            box-shadow: 0 4px 15px rgba(46, 204, 113, 0.4); 
        }
        .btn-checkout:hover { transform: scale(1.05); background: #27ae60; }

        .container { padding: 50px 8%; }
        
        /* Modern Grid Layout */
        .food-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); 
            gap: 25px; 
        }
        
        /* Glass Style Food Card (Bina Photo) */
        .food-card { 
            background: rgba(255, 255, 255, 0.9);
            border-radius: 25px; 
            padding: 30px 20px;
            text-align: center;
            transition: 0.4s ease-in-out; 
            box-shadow: 0 8px 32px rgba(31, 38, 135, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.18);
            position: relative;
            overflow: hidden;
        }

        /* Card ke peeche halka sa design decoration */
        .food-card::before {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 100px;
            height: 100px;
            background: rgba(255, 71, 87, 0.1);
            border-radius: 50%;
        }

        .food-card:hover { 
            transform: translateY(-12px); 
            box-shadow: 0 15px 45px rgba(255, 71, 87, 0.2); 
            background: #fff;
        }
        
        .food-icon {
            font-size: 45px;
            color: #ff4757;
            margin-bottom: 15px;
            background: #fff5f6;
            width: 80px;
            height: 80px;
            line-height: 80px;
            border-radius: 50%;
            margin-left: auto;
            margin-right: auto;
            display: block;
        }
        
        .food-name { font-size: 22px; font-weight: 700; color: #2d3436; margin-bottom: 5px; }
        .food-cat { font-size: 12px; color: #7f8c8d; text-transform: uppercase; font-weight: 600; letter-spacing: 1.5px; margin-bottom: 15px; display: block; }
        .food-price { font-size: 28px; font-weight: 800; color: #ff4757; margin-bottom: 25px; display: block; }
        .food-price span { font-size: 18px; color: #2d3436; margin-right: 2px; }

        .btn-add { 
            background: #2d3436; 
            color: white; 
            padding: 12px 30px; 
            text-decoration: none; 
            border-radius: 50px; 
            font-size: 14px; 
            font-weight: 600; 
            display: inline-block; 
            width: 100%; 
            transition: 0.3s; 
            border: none; 
            cursor: pointer; 
        }
        .btn-add:hover { 
            background: #ff4757; 
            box-shadow: 0 5px 20px rgba(255, 71, 87, 0.4); 
        }
        
        .msg-added { 
            background: #fff; 
            color: #2ecc71; 
            padding: 15px; 
            border-radius: 15px; 
            margin-bottom: 30px; 
            text-align: center; 
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border-left: 6px solid #2ecc71;
        }
    </style>
</head>
<body>

<header>
    <div style="font-size:26px; font-weight:800; letter-spacing: -1px;">FoodiesHub <i class="fas fa-utensils"></i></div>
    <nav>
        <a href="index.jsp" style="color:white; text-decoration:none; font-weight: 600; font-size: 14px;">HOME</a>
    </nav>
</header>

<% 
    // Cart display logic
    List<com.model.CartItem> cart = (List<com.model.CartItem>) session.getAttribute("cart");
    int count = (cart != null) ? cart.size() : 0;
%>
<div class="cart-status">
    <span><i class="fas fa-shopping-bag" style="margin-right:8px;"></i> My Selection: <b><%= count %> Items</b></span>
    <% if(count > 0) { %>
        <a href="cart.jsp" class="btn-checkout">PROCEED TO CART <i class="fas fa-arrow-right" style="margin-left:5px;"></i></a>
    <% } %>
</div>

<div class="container">
    <% if(request.getParameter("msg") != null) { %>
        <div class="msg-added">
            <i class="fas fa-check-circle"></i> Mazedaar! Item selection mein add ho gaya hai.
        </div>
    <% } %>

    <div class="food-grid">
        <% 
            // Fixed list fetch from Servlet
            List<com.model.CartItem> foodList = (List<com.model.CartItem>) request.getAttribute("foodList");
            if (foodList != null && !foodList.isEmpty()) {
                for (com.model.CartItem food : foodList) {
        %>
        <div class="food-card">
            <div class="food-icon">
                <i class="fas fa-bowl-food"></i>
            </div>
            
            <div class="food-info">
                <span class="food-cat">Delicious Dish</span>
                <h3 class="food-name"><%= food.getName() %></h3>
                <span class="food-price"><span>₹</span><%= food.getPrice() %></span>
                
                <a href="AddToCartServlet?id=<%= food.getFoodId() %>&name=<%= food.getName() %>&price=<%= food.getPrice() %>" class="btn-add">
                    ADD TO BAG <i class="fas fa-plus" style="margin-left:8px; font-size:12px;"></i>
                </a>
            </div>
        </div>
        <% 
                } 
            } else { 
        %>
            <div style="grid-column: 1/-1; text-align: center; padding: 100px 0;">
                <i class="fas fa-cookie-bite" style="font-size: 60px; color: #b2bec3; margin-bottom: 20px;"></i>
                <h3 style="color:#636e72;">Bhai, menu empty dikh raha hai!</h3>
                <p style="color:#b2bec3;">Servlet ya Database connection check karein.</p>
            </div>
        <% } %>
    </div>
</div>

</body>
</html>