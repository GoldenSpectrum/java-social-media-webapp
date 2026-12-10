<%@page import="connection.DBConnection"%>
<%@page import="java.sql.*" %>
<%@page import="javax.servlet.http.HttpSession" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="styles.css">
    <title>Admin Dashboard</title>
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

    <div class="containeradmin">
        <h2><%= isSuperAdmin ? "Super Admin Dashboard" : "Admin Dashboard" %></h2>

        <h3>Users List</h3>
        <table border="1">
            <tr><th>Username</th><th>Role</th><th>Actions</th></tr>
            <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                try {
                    conn = DBConnection.connect();
                    
                    if (isSuperAdmin) {
                        stmt = conn.prepareStatement("SELECT user_name, user_role FROM account WHERE user_role != 'super admin'");
                    } else {
                        stmt = conn.prepareStatement("SELECT user_name, user_role FROM account WHERE user_role = 'user'");
                    }

                    rs = stmt.executeQuery();

                    while (rs.next()) {
                        String uName = rs.getString("user_name");
                        String userRole = rs.getString("user_role");

                        out.println("<tr><td>" + uName + "</td><td>" + userRole + "</td><td>");

                        if (isSuperAdmin || "user".equals(userRole)) {
                            out.println("<a href='update.jsp?user=" + uName + "' class='create-btn'>Update</a> ");
                            out.println("<a href='delete.jsp?user=" + uName + "' class='delete-btn'>Delete</a>");
                        }

                        out.println("</td></tr>");
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                    if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                }
            %>
        </table>

        <div class="delete-create-section">
            <a href="create.jsp" class="create-btn">Create a User</a>
        </div>

        <h3>Messages</h3>
        <ul>
            <%
                Connection conn2 = null;
                PreparedStatement stmt2 = null;
                ResultSet rs2 = null;
                try {
                    conn2 = DBConnection.connect();
                    if (isSuperAdmin) {
                        stmt2 = conn2.prepareStatement("SELECT message FROM messages ORDER BY id DESC");
                    } else {
                        stmt2 = conn2.prepareStatement("SELECT message FROM messages ORDER BY id DESC LIMIT 5");
                    }
                    rs2 = stmt2.executeQuery();

                    while (rs2.next()) {
                        out.println("<li>" + rs2.getString("message") + "</li>");
                    }
                } catch (SQLException e) {
                    e.printStackTrace();
                } finally {
                    if (rs2 != null) try { rs2.close(); } catch (SQLException ignore) {}
                    if (stmt2 != null) try { stmt2.close(); } catch (SQLException ignore) {}
                    if (conn2 != null) try { conn2.close(); } catch (SQLException ignore) {}
                }
            %>
        </ul>

        <a href="LogoutServlet">Logout</a>
    </div>
</body>
</html>
