package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import com.db.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewFoodServlet")
public class ViewFoodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><head><title>Admin - Food Management</title>");
        out.println("<link href='https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap' rel='stylesheet'>");
        out.println("<style>");
        out.println("body { font-family: 'Poppins', sans-serif; background: #f4f7f6; padding: 30px; }");
        out.println(".container { max-width: 1100px; margin: auto; background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }");
        out.println(".header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }");
        out.println("table { width: 100%; border-collapse: collapse; }");
        out.println("th { background: #ff4757; color: white; padding: 12px; text-align: left; }");
        out.println("td { padding: 12px; border-bottom: 1px solid #eee; }");
        out.println(".btn-add { background: #2ecc71; color: white; padding: 10px 20px; text-decoration: none; border-radius: 6px; font-weight: 600; }");
        out.println(".action-links a { text-decoration: none; padding: 5px 10px; border-radius: 4px; font-weight: 600; margin-right: 5px; font-size: 13px; }");
        out.println(".edit-link { background: #3498db; color: white; }");
        out.println(".delete-link { background: #e74c3c; color: white; }");
        out.println(".msg { color: #2ecc71; font-weight: 600; margin-bottom: 10px; }");
        out.println("</style></head><body>");

        out.println("<div class='container'>");
        out.println("<div class='header'>");
        out.println("<h2>Menu Items List</h2>");
        // Hyphen removed to match your 'addfood.jsp'
        out.println("<a href='addfood.jsp' class='btn-add'>+ Add New Dish</a>");
        out.println("</div>");

        if(request.getParameter("msg") != null) {
            out.println("<p class='msg'>✓ Operation Successful!</p>");
        }

        out.println("<table><thead><tr>");
        out.println("<th>ID</th><th>Name</th><th>Category</th><th>Price</th><th>Description</th><th>Action</th>");
        out.println("</tr></thead><tbody>");

        try (Connection con = DBConnection.getConnection()) {
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM food_items"); //

            while (rs.next()) {
                int id = rs.getInt("id");
                out.println("<tr>");
                out.println("<td>" + id + "</td>");
                out.println("<td>" + rs.getString("name") + "</td>");
                out.println("<td>" + rs.getString("category") + "</td>");
                out.println("<td>₹" + rs.getDouble("price") + "</td>");
                out.println("<td>" + rs.getString("description") + "</td>");
                // Action Column with Edit and Delete
                out.println("<td class='action-links'>");
                out.println("<a href='editFood.jsp?id=" + id + "' class='edit-link'>Edit</a>");
                out.println("<a href='DeleteFoodServlet?id=" + id + "' class='delete-link' onclick='return confirm(\"Pakka delete karu?\")'>Delete</a>");
                out.println("</td>");
                out.println("</tr>");
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
        }

        out.println("</tbody></table>");
        out.println("<br><a href='index.jsp' style='color:#999; text-decoration:none;'>← Home</a>");
        out.println("</div></body></html>");
    }
}