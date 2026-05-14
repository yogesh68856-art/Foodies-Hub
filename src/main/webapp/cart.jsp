<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.model.CartItem" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Selection - FoodiesHub</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { 
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); 
            min-height: 100vh; padding: 40px 20px;
        }
        .cart-container { 
            max-width: 900px; margin: auto; background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(15px); padding: 40px; border-radius: 30px; 
            box-shadow: 0 20px 50px rgba(0,0,0,0.1); border: 1px solid rgba(255, 255, 255, 0.3);
        }
        h2 { font-weight: 700; color: #2d3436; margin-bottom: 30px; display: flex; align-items: center; gap: 15px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 30px; }
        th { text-align: left; padding: 15px; border-bottom: 2px solid #ff4757; color: #ff4757; text-transform: uppercase; font-size: 13px; }
        td { padding: 18px 15px; border-bottom: 1px solid rgba(0,0,0,0.05); }
        .item-name { font-weight: 600; color: #2d3436; font-size: 16px; }
        .btn-remove {
            color: #ff4757; background: #fff5f6; padding: 8px 12px; border-radius: 10px;
            text-decoration: none; font-size: 13px; font-weight: 600; transition: 0.3s;
        }
        .btn-remove:hover { background: #ff4757; color: white; }
        .total-amount-box { 
            text-align: right; font-size: 24px; font-weight: 800; margin: 20px 0;
            color: #ff4757; padding: 20px; background: #fff5f6; border-radius: 15px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .delivery-card { background: #f8f9fa; padding: 30px; border-radius: 20px; margin-top: 40px; border: 1px dashed #ff4757; }
        input, textarea { width: 100%; padding: 15px; margin: 12px 0; border: 2px solid #eee; border-radius: 12px; outline: none; transition: 0.3s; }
        input:focus { border-color: #ff4757; }
        .btn-order { background: #2ecc71; color: white; padding: 18px; border-radius: 50px; display: block; width: 100%; font-weight: 700; font-size: 18px; border: none; cursor: pointer; transition: 0.3s; margin-top: 20px; }
        .btn-order:hover { background: #27ae60; transform: translateY(-3px); }
    </style>
</head>
<body>

<div class="cart-container">
    <a href="MenuServlet" style="color: #ff4757; text-decoration: none; font-weight: 600; margin-bottom: 20px; display: inline-block;">
        <i class="fas fa-arrow-left"></i> Continue Shopping
    </a>
    
    <h2><i class="fas fa-shopping-basket" style="color:#ff4757"></i> Your Selected Items</h2>

    <table>
        <thead>
            <tr>
                <th>Item Name</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Subtotal</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% 
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                double grandTotal = 0;

                if (cart != null && !cart.isEmpty()) {
                    for (CartItem item : cart) {
                        double subtotal = item.getPrice() * item.getQuantity();
                        grandTotal += subtotal;
            %>
            <tr>
                <td class="item-name"><%= item.getName() %></td>
                <td>₹<%= item.getPrice() %></td>
                <td><span style="background:#eee; padding:5px 12px; border-radius:8px;"><%= item.getQuantity() %></span></td>
                <td style="font-weight:700;">₹<%= subtotal %></td>
                <td>
                    <%-- Fixed Remove Link --%>
                    <a href="AddToCartServlet?action=remove&id=<%= item.getFoodId() %>" class="btn-remove">
                        <i class="fas fa-trash"></i> Remove
                    </a>
                </td>
            </tr>
            <% 
                    } 
                } else { 
            %>
            <tr><td colspan="5" style="text-align:center; padding:50px; color:#888;">Cart khali hai bhai! Kuch mangwa lo.</td></tr>
            <% } %>
        </tbody>
    </table>

    <% if (grandTotal > 0) { %>
        <div class="total-amount-box">
            <span style="color:#2d3436; font-size:18px;">Total Amount to Pay:</span>
            <span>₹<%= grandTotal %></span>
        </div>

        <div class="delivery-card">
            <h3><i class="fas fa-truck"></i> Delivery Details</h3>
            <form action="OrderServlet" method="post">
                <input type="text" name="name" placeholder="Enter Full Name" required>
                <input type="text" name="phone" placeholder="Mobile Number" required>
                <textarea name="address" placeholder="Complete Delivery Address" rows="3" required></textarea>
                <button type="submit" class="btn-order">Place Order & Pay Now</button>
            </form>
        </div>
    <% } %>
</div>
</body>
</html>