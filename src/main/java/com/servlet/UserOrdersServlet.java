package com.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import com.db.DBConnection;
import com.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UserOrdersServlet")
public class UserOrdersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Map<String, Object>> orderList = new ArrayList<>();
        // Query using correct database column 'order_id'
        String sql = "SELECT order_id, order_date, total_amount, status FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, user.getId());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> order = new HashMap<>();
                    order.put("id", rs.getInt("order_id")); 
                    order.put("date", rs.getTimestamp("order_date"));
                    order.put("total", rs.getDouble("total_amount"));
                    order.put("status", rs.getString("status"));
                    orderList.add(order);
                }
            }
            request.setAttribute("orderList", orderList);
            request.getRequestDispatcher("userOrders.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("MenuServlet?error=history_failed");
        }
    }
}