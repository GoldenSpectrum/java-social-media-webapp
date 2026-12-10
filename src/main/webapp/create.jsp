<%@ page import="connection.DBConnection" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="styles.css">
    <title>Create User</title>
</head>
<body>
    <%
        HttpSession userSession = request.getSession(false);
        String loggedInUser = (userSession != null) ? (String) userSession.getAttribute("username") : null;
        String role = (userSession != null) ? (String) userSession.getAttribute("role") : null;

        if (loggedInUser == null || (!"admin".equals(role) && !"super admin".equals(role))) {
            response.sendRedirect("login.jsp");
            return;
        }

        boolean isSuperAdmin = "super admin".equals(role);
    %>
    <div class="containergeneric">
        <h2>Create User</h2>

        <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
        <% if (errorMessage != null) { %>
            <p style="color: red;"><%= errorMessage %></p>
        <% } %>

        <form action="CreateUserServlet" method="post">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>
            <br>

            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            <br>

            <label for="role">Role:</label>
            <select id="role" name="role" <%= isSuperAdmin ? "" : "disabled" %>>
                <option value="user">User</option>
                <% if (isSuperAdmin) { %>
                    <option value="admin">Admin</option>
                <% } %>
            </select>

            <% if (!isSuperAdmin) { %>
                <input type="hidden" name="role" value="user">
            <% } %>
            <br>

            <button type="submit" class="create-btn">Create User</button>
        </form>

        <a href="admin.jsp">Back</a>
    </div>
</body>
</html>
