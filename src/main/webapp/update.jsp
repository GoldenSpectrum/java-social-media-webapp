<%@ page import="connection.DBConnection, java.sql.*, java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>Update Users</title>
        <style>
            input[type="text"], input[type="password"] {
                width: 200px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            th, td {
                padding: 10px;
                border: 1px solid black;
                text-align: left;
            }
        </style>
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

        <div class="containeredit">
            <h2>Update Users</h2>
            <%
                List<String> errorMessages = (List<String>) request.getAttribute("errorMessages");
                if (errorMessages != null && !errorMessages.isEmpty()) {
            %>
                <div class="error-box">
                    <ul>
                    <% for (String error : errorMessages) { %>
                        <li><%= error %></li>
                    <% } %>
                    </ul>
                </div>
            <% } %>

            <form action="UpdateUserServlet" method="post">
                <table>
                    <thead>
                        <tr>
                            <th>Username</th>
                            <th>Password</th>
                            <th>New Username</th>
                            <th>New Password</th>
                            <% if (isSuperAdmin) { %>
                                <th>New Role (Type "user" or "admin")</th>
                            <% } %>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = null;
                            PreparedStatement stmt = null;
                            ResultSet rs = null;

                            try {
                                conn = DBConnection.connect();
                                if (isSuperAdmin) {
                                    stmt = conn.prepareStatement("SELECT user_name, password, user_role FROM account WHERE user_role != 'super admin'");
                                } else {
                                    stmt = conn.prepareStatement("SELECT user_name, password, user_role FROM account WHERE user_role = 'user'");
                                }
                                rs = stmt.executeQuery();
                                
                                while (rs.next()) {
                                    String username = rs.getString("user_name");
                                    String password = rs.getString("password");
                                    String userRole = rs.getString("user_role");

                                    String prevNewUsername = request.getParameter("newUsername_" + username);
                                    String prevNewPassword = request.getParameter("newPassword_" + username);
                                    String prevNewRole = request.getParameter("newRole_" + username);
                        %>
                                    <tr>
                                        <td><%= username %></td>
                                        <td><%= password %></td>
                                        <td><input type="text" name="newUsername_<%= username %>" maxlength="20" placeholder="Enter new username"></td>
                                        <td><input type="password" name="newPassword_<%= username %>" maxlength="20" placeholder="Enter new password"></td>
                                        <% if (isSuperAdmin) { %>
                                            <td><input type="text" name="newRole_<%= username %>" maxlength="20" placeholder="Enter role"></td>
                                        <% } else { %>
                                            <input type="hidden" name="newRole_<%= username %>" value="user">
                                        <% } %>
                                    </tr>
                        <%
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                            } finally {
                                if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
                                if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
                                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
                            }
                        %>
                    </tbody>
                </table>
                <br>
                <button type="submit">Update Selected</button>
            </form>
            <a href="admin.jsp">Back</a>
        </div>
    </body>
</html>
