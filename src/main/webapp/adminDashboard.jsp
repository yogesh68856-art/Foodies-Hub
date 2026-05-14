<%@ page session="true" %>
<%
String role = (String) session.getAttribute("userRole");

if(role == null || !role.equals("admin")){
    response.sendRedirect("login.jsp");
}
%>

<h2>Welcome Admin</h2>
<a href="logout.jsp">Logout</a>
<h3>Add Food Item</h3>

<form action="AddFoodServlet" method="post">
    Name: <input type="text" name="name" required><br><br>
    Category: <input type="text" name="category" required><br><br>
    Price: <input type="number" step="0.01" name="price" required><br><br>
    Description: <input type="text" name="description" required><br><br>
    <input type="submit" value="Add Food">
</form>
<br><br>
<a href="ViewFoodServlet">View All Food Items</a>