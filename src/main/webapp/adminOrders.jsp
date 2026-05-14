<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Manage Orders</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f1f2f6; padding: 30px; }
        .admin-container { max-width: 1100px; margin: auto; background: white; padding: 25px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); }
        h2 { color: #2f3542; border-bottom: 2px solid #ff4757; padding-bottom: 10px; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #ff4757; color: white; padding: 12px; text-align: left; }
        td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; }
        .status-select { padding: 5px; border-radius: 5px; border: 1px solid #ccc; outline: none; }
        .btn-update { background: #2ecc71; color: white; border: none; padding: 6px 12px; border-radius: 4px; cursor: pointer; font-weight: 600; }
        .status-placed { color: #e67e22; font-weight: bold; background: #fff3e0; padding: 2px 8px; border-radius: 10px; }
        .status-delivered { color: #2ecc71; font-weight: bold; background: #e8f5e9; padding: 2px 8px; border-radius: 10px; }
        .status-cancelled { color: #e74c3c; font-weight: bold; background: #fdeaea; padding: 2px 8px; border-radius: 10px; }
        .status-cooking { color: #3498db; font-weight: bold; background: #ebf5fb; padding: 2px 8px; border-radius: 10px; }
    </style>
</head>
<body>
<div class="admin-container">
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2>📦 Order Management</h2>
        <a href="adminDashboard.jsp" style="text-decoration:none; color:#ff4757; font-weight:600;">← Back</a>
    </div>
    
    <% if(request.getParameter("msg") != null) { %>
        <div style="background:#d4edda; color:#155724; padding:10px; border-radius:5px; margin-bottom:15px;">✓ Status updated successfully!</div>
    <% } %>

    <table>
        <thead>
            <tr>
                <th>Order #</th>
                <th>Customer Info</th>
                <th>Address & Date</th>
                <th>Amount</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% 
                List<Map<String, Object>> orders = (List<Map<String, Object>>) request.getAttribute("allOrders");
                if (orders != null && !orders.isEmpty()) {
                    for (Map<String, Object> order : orders) {
            %>
            <tr>
                <td>#<%= order.get("id") %></td>
                <td><b><%= order.get("customer") %></b><br><%= order.get("phone") %></td>
                <td><%= order.get("address") %><br><small style="color:#888;"><%= order.get("date") %></small></td>
                <td>₹<%= order.get("total") %></td>
                <td>
                    <span class="status-<%= order.get("status").toString().toLowerCase() %>">
                        <%= order.get("status") %>
                    </span>
                </td>
                <td>
                    <form action="AdminOrdersServlet" method="post" style="display:flex; gap:5px;">
                        <input type="hidden" name="orderId" value="<%= order.get("id") %>">
                        <select name="status" class="status-select">
                            <option value="Placed" <%= order.get("status").equals("Placed")?"selected":"" %>>Placed</option>
                            <option value="Cooking" <%= order.get("status").equals("Cooking")?"selected":"" %>>Cooking</option>
                            <option value="Delivered" <%= order.get("status").equals("Delivered")?"selected":"" %>>Delivered</option>
                            <option value="Cancelled" <%= order.get("status").equals("Cancelled")?"selected":"" %>>Cancelled</option>
                        </select>
                        <button type="submit" class="btn-update">Update</button>
                    </form>
                </td>
            </tr>
            <% } } else { %>
                <tr><td colspan="6" style="text-align:center; padding:30px;">No orders found yet.</td></tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>