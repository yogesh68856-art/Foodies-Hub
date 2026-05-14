package com.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import com.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action"); 
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");

        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        // --- REMOVE LOGIC ---
        if ("remove".equals(action) && idStr != null) {
            int idToRemove = Integer.parseInt(idStr);
            // Item dhoondo aur remove karo
            cart.removeIf(item -> item.getFoodId() == idToRemove);
            
            session.setAttribute("cart", cart);
            // Sabse important: Wapas Cart page pe hi bhejo
            response.sendRedirect("cart.jsp");
            return;
        }

        // --- ADD LOGIC ---
        try {
            int foodId = Integer.parseInt(idStr);
            double price = Double.parseDouble(priceStr);

            boolean found = false;
            for (CartItem item : cart) {
                if (item.getFoodId() == foodId) {
                    item.setQuantity(item.getQuantity() + 1);
                    found = true;
                    break;
                }
            }

            if (!found) {
                CartItem item = new CartItem();
                item.setFoodId(foodId);
                item.setName(name);
                item.setPrice(price);
                item.setQuantity(1);
                cart.add(item); 
            }

            session.setAttribute("cart", cart);
            response.sendRedirect("MenuServlet?msg=added");

        } catch (Exception e) {
            response.sendRedirect("MenuServlet?error=server_error");
        }
    }
}