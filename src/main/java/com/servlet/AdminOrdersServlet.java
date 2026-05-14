package com.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import com.db.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminOrdersServlet")
public class AdminOrdersServlet extends HttpServlet { // Make sure name is AdminOrdersServlet in your file
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Map<String, Object>> allOrders = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            // SELECT * works but using specific names is safer
            String sql = "SELECT order_id, user_id, customer_name, phone, address, total_amount, order_date, status FROM orders ORDER BY order_date DESC";
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("id", rs.getInt("order_id")); 
                order.put("customer", rs.getString("customer_name"));
                order.put("phone", rs.getString("phone"));
                order.put("address", rs.getString("address"));
                order.put("total", rs.getDouble("total_amount"));
                order.put("status", rs.getString("status"));
                order.put("date", rs.getTimestamp("order_date"));
                allOrders.add(order);
            }
            request.setAttribute("allOrders", allOrders);
            request.getRequestDispatcher("adminOrders.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?error=fetch_failed");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String newStatus = request.getParameter("status");

        try (Connection con = DBConnection.getConnection()) {
            // Column name fixed: order_id
            String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, newStatus);
            ps.setInt(2, orderId);
            ps.executeUpdate();
            response.sendRedirect("AdminOrdersServlet?msg=updated");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AdminOrdersServlet?error=update_failed");
        }
    }
}