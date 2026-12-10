<%@ page import="java.sql.*" %>
<%@ page import="connection.DBConnection" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>My Profile</title>
    </head>
<body>
    <div class="containergeneric">
        <h2>My Profile</h2>

        <% String username = (String) session.getAttribute("username");
           if (username == null) {
               response.sendRedirect("login.jsp"); // Redirect to login if no user is found
               return;
           } 
        %>

        <form action="PostServlet" method="post" class="post-form">
            <textarea name="newPost" maxlength="200" required placeholder="Write something..."></textarea>
            <button type="submit" class="post-btn">Post</button>
        </form>

        <h3>My Posts</h3>
        <ul class="post-list">
            <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    conn = DBConnection.connect();
                    stmt = conn.prepareStatement("SELECT post1, post2, post3, post4, post5 FROM posts WHERE user_name = ?");
                    stmt.setString(1, username);
                    rs = stmt.executeQuery();

                    if (rs.next()) {
                        boolean hasPosts = false;
                        for (int i = 1; i <= 5; i++) {
                            String post = rs.getString("post" + i);
                            if (post != null) {
                                hasPosts = true;
            %>
                                <li class="post-item">
                                    <span><%= post %></span>
                                    <form action="DeletePostServlet" method="post">
                                        <input type="hidden" name="postIndex" value="<%= i %>">
                                        <button type="submit" class="delete-post-btn">Delete</button>
                                    </form>
                                </li>
            <% 
                            }
                        }
                        if (!hasPosts) {
                            out.println("<p class='no-posts'>No posts yet.</p>");
                        }
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                }
            %>
        </ul>

        <a href="landing.jsp" class="back-btn">Back to Home</a>
    </div>
</body>
</html>
