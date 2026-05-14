<%@ page session="true" %>
<%
String role = (String) session.getAttribute("userRole");

if(role == null){
    response.sendRedirect("login.jsp");
}
%>

<h2>Welcome User</h2>
<a href="logout.jsp">Logout</a>