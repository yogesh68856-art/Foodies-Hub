package com.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.List;
import com.db.DBConnection;
import com.model.CartItem;
import com.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Cart fetch karna
        Object cartObj = session.getAttribute("cart");
        List<CartItem> cart = null;
        if (cartObj instanceof List) {
            cart = (List<CartItem>) cartObj;
        }

        if (user == null || cart == null || cart.isEmpty()) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        double total = 0;
        for(CartItem item : cart) { total += item.getPrice() * item.getQuantity(); }

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // 1. Insert Order
            String orderSql = "INSERT INTO orders (user_id, customer_name, phone, address, total_amount, status) VALUES (?, ?, ?, ?, ?, 'Placed')";
            PreparedStatement ps = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, user.getId());
            ps.setString(2, name);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setDouble(5, total);
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) orderId = rs.getInt(1);

            // 2. Insert Order Items
            String itemSql = "INSERT INTO order_items (order_id, food_id, quantity) VALUES (?, ?, ?)";
            PreparedStatement psItem = con.prepareStatement(itemSql);
            for (CartItem item : cart) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getFoodId());
                psItem.setInt(3, item.getQuantity());
                psItem.addBatch();
            }
            psItem.executeBatch();
            con.commit();

            // BILL LOGIC: Redirect se pehle items ko "lastOrderItems" mein save karo
            session.setAttribute("lastOrderItems", cart);
            session.removeAttribute("cart"); // Purana cart khali karo
            
            response.sendRedirect("success.jsp?oid=" + orderId);

        } catch (Exception e) {
            if(con != null) try { con.rollback(); } catch(Exception ex) {}
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=1");
        } finally {
            if(con != null) try { con.close(); } catch(Exception e) {}
        }
    }
}