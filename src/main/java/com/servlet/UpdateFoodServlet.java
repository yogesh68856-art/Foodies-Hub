package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.db.DBConnection;

@WebServlet("/UpdateFoodServlet")
public class UpdateFoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Parameters fetch karna
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String description = request.getParameter("description");

        // 2. Null Check: Agar koi parameter missing hai toh error se bachao
        if (idStr == null || name == null || priceStr == null) {
            System.out.println("Error: Required parameters are missing.");
            response.sendRedirect("ViewFoodServlet?error=missing_data");
            return;
        }

        try {
            // 3. String data ko convert karna safely
            int id = Integer.parseInt(idStr);
            double price = Double.parseDouble(priceStr);

            Connection con = DBConnection.getConnection();

            // SQL Query: Table name check kar lena 'food_items' hi hai na
            String sql = "UPDATE food_items SET name=?, category=?, price=?, description=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, category);
            ps.setDouble(3, price);
            ps.setString(4, description);
            ps.setInt(5, id);

            int result = ps.executeUpdate();

            if (result > 0) {
                // Success: Wapas list page pe message ke saath
                response.sendRedirect("ViewFoodServlet?msg=updated");
            } else {
                response.sendRedirect("ViewFoodServlet?error=not_found");
            }

            // Connection close (Optional but good practice)
            ps.close();

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("ViewFoodServlet?error=invalid_format");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewFoodServlet?error=server_error");
        }
    }
}