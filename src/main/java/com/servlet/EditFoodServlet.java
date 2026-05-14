package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.db.DBConnection;

@WebServlet("/EditFoodServlet")
public class EditFoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect("ViewFoodServlet?error=id_missing");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Connection con = DBConnection.getConnection();
            
            String sql = "SELECT * FROM food_items WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Data ko attributes mein set karna
                request.setAttribute("id", rs.getInt("id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("category", rs.getString("category"));
                request.setAttribute("price", rs.getDouble("price"));
                request.setAttribute("description", rs.getString("description"));
                
                // JSP page pe forward karna
                request.getRequestDispatcher("editFood.jsp").forward(request, response);
            } else {
                response.sendRedirect("ViewFoodServlet?error=not_found");
            }
            
            ps.close();

        } catch (NumberFormatException e) {
            response.sendRedirect("ViewFoodServlet?error=invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewFoodServlet?error=server_error");
        }
    }
}