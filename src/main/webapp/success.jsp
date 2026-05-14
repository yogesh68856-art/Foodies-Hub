<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.CartItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Invoice - FoodiesHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f0f2f5; padding: 30px; }
        .invoice-box { max-width: 700px; margin: auto; padding: 30px; background: #fff; border-radius: 15px; box-shadow: 0 0 20px rgba(0,0,0,0.1); border-top: 10px solid #ff4757; }
        .header { display: flex; justify-content: space-between; margin-bottom: 30px; }
        .brand { font-size: 32px; font-weight: 700; color: #ff4757; }
        .order-info { text-align: right; font-size: 14px; color: #555; }
        
        table { width: 100%; border-collapse: collapse; margin: 25px 0; }
        th { background: #f8f9fa; padding: 15px; text-align: left; border-bottom: 2px solid #eee; color: #333; }
        td { padding: 15px; border-bottom: 1px solid #f1f1f1; color: #555; }
        
        .total-row { font-size: 22px; font-weight: 700; text-align: right; padding-top: 20px; color: #2d3436; }
        .btn-group { text-align: center; margin-top: 40px; }
        .btn { padding: 12px 30px; border-radius: 30px; text-decoration: none; font-weight: 600; cursor: pointer; border: none; transition: 0.3s; display: inline-block; font-size: 14px; }
        .btn-print { background: #2ecc71; color: white; margin-right: 15px; }
        .btn-orders { background: #1e90ff; color: white; margin-right: 15px; }
        .btn-home { background: #ff4757; color: white; }
        .btn:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        
        @media print { .no-print { display: none; } body { padding: 0; background: white; } .invoice-box { box-shadow: none; border: 1px solid #eee; max-width: 100%; } }
    </style>
</head>
<body>

<div class="invoice-box">
    <div class="header">
        <div class="brand">FoodiesHub</div>
        <div class="order-info">
            <b>Order ID:</b> #<%= (request.getParameter("oid") != null) ? request.getParameter("oid") : "N/A" %><br>
            <b>Date:</b> <%= new java.util.Date().toString().substring(0, 16) %><br>
            <b>Status:</b> <span style="color:#2ecc71">Order Placed</span>
        </div>
    </div>

    <div style="border-bottom: 1px solid #eee; padding-bottom: 15px; margin-bottom: 15px;">
        <h3 style="margin-bottom: 5px;">Payment Receipt</h3>
        <p style="font-size: 14px; color: #888;">Shukriya! Aapka khana jaldi hi pahunch jayega.</p>
    </div>

    <table>
        <thead>
            <tr>
                <th>Item Name</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Subtotal</th>
            </tr>
        </thead>
        <tbody>
            <% 
                List<CartItem> items = (List<CartItem>) session.getAttribute("lastOrderItems");
                double grandTotal = 0;
                if (items != null) {
                    for (CartItem item : items) {
                        double subtotal = item.getPrice() * item.getQuantity();
                        grandTotal += subtotal;
            %>
            <tr>
                <td><b><%= item.getName() %></b></td>
                <td>₹<%= item.getPrice() %></td>
                <td>x <%= item.getQuantity() %></td>
                <td>₹<%= subtotal %></td>
            </tr>
            <% 
                    }
                } else {
            %>
            <tr><td colspan="4" style="text-align:center; padding: 40px;">No details found. Check history below.</td></tr>
            <% } %>
        </tbody>
    </table>

    <div class="total-row">
        Total Paid: <span style="color:#ff4757">₹<%= grandTotal %></span>
    </div>

    <div class="btn-group no-print">
        <button onclick="window.print()" class="btn btn-print">Print Bill 🖨️</button>
        <a href="UserOrdersServlet" class="btn btn-orders">My Order History 📜</a>
        <a href="MenuServlet" class="btn btn-home">Order More Food</a>
    </div>
</div>

<p style="text-align:center; margin-top: 30px; color: #999; font-size: 12px;" class="no-print">
    © 2026 FoodiesHub Management System
</p>

</body>
</html>