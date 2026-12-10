<%@ page import="java.sql.*" %>
<%@ page import="connection.DBConnection" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>Manage Followed Users</title>
    </head>
<body>
    <div class="containergeneric">
        <h2>Manage Followed Users</h2>

        <% String error = request.getParameter("error"); 
           String success = request.getParameter("success"); %>
        <% if (error != null) { %>
            <p><%= error %></p>
        <% } %>
        <% if (success != null) { %>
            <p><%= success %></p>
        <% } %>

        <form action="FollowServlet" method="post">
            <label for="followUsername">Follow Username:</label>
            <input type="text" name="followUsername" id="followUsername" required>
            <button type="submit">Follow</button>
        </form>

        <h3>Followed Users</h3>
        <ul class="followed-list">
            <%
                Connection conn = DBConnection.connect();
                PreparedStatement stmt = conn.prepareStatement("SELECT follow1, follow2, follow3 FROM follows WHERE user_name = ?");
                stmt.setString(1, (String) session.getAttribute("username"));
                ResultSet rs = stmt.executeQuery();

                if (rs.next()) {
                    for (int i = 1; i <= 3; i++) {
                        String followedUser = rs.getString("follow" + i);
                        if (followedUser != null) {
            %>
                        <li class="followed-item">
                            <span><%= followedUser %></span>
                            <form action="UnfollowServlet" method="post">
                                <input type="hidden" name="unfollowIndex" value="<%= i %>">
                                <button type="submit">Unfollow</button>
                            </form>
                        </li>
            <% } } } %>
        </ul>
        <a href="landing.jsp">Back to Home</a>
    </div>
</body>
</html>
