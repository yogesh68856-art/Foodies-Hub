package com.servlet;

import java.io.IOException;
import java.sql.*;
import com.db.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String role = request.getParameter("role");
        String adminKey = request.getParameter("adminKey");

        // Admin Security Check
        if ("admin".equals(role)) {
            if (!"SQUAD786".equals(adminKey)) {
                response.sendRedirect("register.jsp?error=wrongKey");
                return;
            }
        }

        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO users (name, email, password, mobile, role) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, pass);
            ps.setString(4, mobile);
            ps.setString(5, role);

            int i = ps.executeUpdate();
            if (i > 0) {
                response.sendRedirect("login.jsp?msg=success");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=db");
        }
    }
}