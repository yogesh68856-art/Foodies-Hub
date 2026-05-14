package com.servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Cart session se nikaalo
        List<Map<String, Object>> cart =
                (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart != null) {

            // index parameter lo
            String indexStr = request.getParameter("index");

            if (indexStr != null) {
                int index = Integer.parseInt(indexStr);

                // Safety check
                if (index >= 0 && index < cart.size()) {
                    cart.remove(index);
                }
            }
        }

        // wapas cart page pe bhej do
        response.sendRedirect("cart.jsp");
    }
}