<%@ page import="java.sql.*" %>
<%
ResultSet rs = (ResultSet) request.getAttribute("foodList");
%>

<h2>All Food Items</h2>

<table border="1" cellpadding="8">
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Category</th>
    <th>Price</th>
    <th>Description</th>
    <th>Action</th>
</tr>

<%
while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("category") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td><%= rs.getString("description") %></td>
    <td>
        <a href="EditFoodServlet?id=<%= rs.getInt("id") %>">Edit</a> |
        <a href="DeleteFoodServlet?id=<%= rs.getInt("id") %>">Delete</a>
    </td>
</tr>
<%
}
%>

</table>

<br><br>
<a href="adminDashboard.jsp">Back to Dashboard</a>