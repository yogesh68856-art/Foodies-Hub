<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<h2>Edit Food Item</h2>

<form action="UpdateFoodServlet" method="post">

    <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">

    <label>Name:</label><br>
    <input type="text" name="name" 
        value="<%= request.getAttribute("name") %>" required><br><br>

    <label>Category:</label><br>
    <input type="text" name="category" 
        value="<%= request.getAttribute("category") %>" required><br><br>

    <label>Price:</label><br>
    <input type="number" name="price" step="0.01"
        value="<%= request.getAttribute("price") %>" required><br><br>

    <label>Description:</label><br>
    <textarea name="description" required><%= request.getAttribute("description") %></textarea><br><br>

    <button type="submit">Update Food</button>

</form>

<br>
<a href="ViewFoodServlet">Back to List</a>