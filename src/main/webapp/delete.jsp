<%@ page import="connection.DBConnection, java.sql.*" %>
<%@page import="javax.servlet.http.HttpSession" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>Delete Users</title>
        <style>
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
            <h2>Delete Users</h2>
            <form action="DeleteUserServlet" method="post" onsubmit="return confirm('Are you sure you want to delete the selected users?');">
                <table>
                    <thead>
                        <tr>                           
                            <th>Username</th>
                            <th>Password</th>
                            <th>Role</th>
                            <th>Select</th>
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
                        %>
                                    <tr>
                                        <td><%= username %></td>
                                        <td><%= password %></td>
                                        <td><%= userRole %></td>
                                        <td><input type="checkbox" name="usernames" value="<%= username %>"></td>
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
                <button type="submit">Delete Selected</button>
            </form>
            <a href="admin.jsp">Back</a>
        </div>
    </body>
</html>