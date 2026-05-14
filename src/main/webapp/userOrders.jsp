<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders - FoodiesHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f4f7f6; padding: 40px; }
        .container { max-width: 800px; margin: auto; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .order-card { background: white; padding: 20px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); margin-bottom: 15px; display: flex; justify-content: space-between; align-items: center; border-left: 5px solid #ff4757; }
        .status-badge { background: #e3f2fd; color: #1976d2; padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; text-transform: uppercase; }
        .btn-back { text-decoration: none; color: #ff4757; font-weight: 600; }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h2>My Order History 📜</h2>
        <a href="MenuServlet" class="btn-back">← Back to Menu</a>
    </div>
    <% 
        List<Map<String, Object>> orders = (List<Map<String, Object>>) request.getAttribute("orderList");
        if (orders != null && !orders.isEmpty()) {
            for (Map<String, Object> order : orders) {
    %>
    <div class="order-card">
        <div>
            <h4 style="margin:0;">Order #<%= order.get("id") %></h4>
            <p style="font-size:12px; color:#888; margin:5px 0 0;"><%= order.get("date") %></p>
        </div>
        <div style="text-align:right;">
            <span class="status-badge"><%= order.get("status") %></span>
            <div style="font-weight:700; margin-top:5px; font-size:18px;">₹<%= order.get("total") %></div>
        </div>
    </div>
    <% } } else { %>
        <div style="text-align:center; padding:50px; background:white; border-radius:12px;">
            <p>Bhai, history khali hai. Kuch kha lo! 🍔</p>
        </div>
    <% } %>
</div>
</body>
</html>