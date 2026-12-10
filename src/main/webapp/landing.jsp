<%@ page import="java.sql.*" %>
<%@ page import="connection.DBConnection" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>Welcome</title>
    </head>
    <body>
        <div class="containeruser">
        <h2>Welcome, <%= (String)session.getAttribute("username") %>!</h2>
         <a href="profile.jsp">Profile</a> | <a href="users.jsp">Manage Followed Users</a> | <a href="help.jsp">Help</a> | <a href="LogoutServlet">Logout</a>
        <h3>Followed Users' Latest Posts:</h3>
        <ul>
            <%
                String username = (String) session.getAttribute("username");
                if (username == null) {
                    response.sendRedirect("login.jsp"); // Redirect to login if no user
                    return;
                }
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    conn = DBConnection.connect();
                    if (conn == null) {
                        throw new SQLException("Database connection failed.");
                    }
                    stmt = conn.prepareStatement("SELECT follow1, follow2, follow3 FROM follows WHERE user_name = ?");
                    stmt.setString(1, username);
                    rs = stmt.executeQuery();
                     
                    
      
                    while (rs.next()) {
                        for (int i = 1; i <= 3; i++) {
                            String followedUser = rs.getString("follow" + i);
                            if (followedUser != null) {
                                PreparedStatement postStmt = null;
                                ResultSet postRs = null;
                                try {
                                    postStmt = conn.prepareStatement("SELECT post1 FROM posts WHERE user_name = ?");
                                    postStmt.setString(1, followedUser);
                                    postRs = postStmt.executeQuery();
                                    if (postRs.next()) {
                                        out.println("<li>" + followedUser + ": " + postRs.getString("post1") + "</li>");
                                    }
                                } finally {
                                    if (postRs != null) try { postRs.close(); } catch (SQLException ignored) {}
                                    if (postStmt != null) try { postStmt.close(); } catch (SQLException ignored) {}
                                }
                            }
                        }
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignored) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignored) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignored) {}
                }
            %>
        </ul>
       
        </div>
        </body>
</html>