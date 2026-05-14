package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import com.db.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddFoodServlet")
public class AddFoodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Form se data nikalna
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String description = request.getParameter("description");

        try (Connection con = DBConnection.getConnection()) {
            double price = Double.parseDouble(priceStr);

            // Database mein insert query
            String sql = "INSERT INTO food_items (name, category, price, description) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, category);
            ps.setDouble(3, price);
            ps.setString(4, description);

            int result = ps.executeUpdate();

            if (result > 0) {
                // Item add hone ke baad wapas ViewFoodServlet par redirect
                response.sendRedirect("ViewFoodServlet?msg=success");
            } else {
                response.sendRedirect("addfood.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            // Error aane par wapas form par bhejna
            response.sendRedirect("addfood.jsp?error=db_error");
        }
    }
}