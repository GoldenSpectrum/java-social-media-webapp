import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;
import java.sql.*;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection conn = null;
        PreparedStatement selectStmt = null;
        PreparedStatement updateStmt = null;
        List<String> updatedUsers = new ArrayList<>();
        List<String> errors = new ArrayList<>();
        
        List<String> allowedRoles = Arrays.asList("admin", "user");

        try {
            conn = DBConnection.connect();
            conn.setAutoCommit(false);

            Set<String> usernames = new HashSet<>();
            for (String paramName : request.getParameterMap().keySet()) {
                if (paramName.startsWith("newUsername_") || paramName.startsWith("newPassword_") || paramName.startsWith("newRole_")) {
                    usernames.add(paramName.substring(paramName.indexOf("_") + 1));
                }
            }

            for (String username : usernames) {
                String newUsername = request.getParameter("newUsername_" + username);
                String newPassword = request.getParameter("newPassword_" + username);
                String newRole = request.getParameter("newRole_" + username);

                // Validate role
                if (newRole != null && !newRole.isEmpty() && !allowedRoles.contains(newRole.toLowerCase())) {
                    errors.add("Invalid role for user: " + username + ". Allowed roles: Admin, User");
                    continue; // Skip updating this user
                }

                selectStmt = conn.prepareStatement("SELECT user_name, password, user_role FROM account WHERE user_name = ?");
                selectStmt.setString(1, username);
                ResultSet rs = selectStmt.executeQuery();

                if (rs.next()) {
                    String oldUsername = rs.getString("user_name");
                    String oldPassword = rs.getString("password");
                    String oldRole = rs.getString("user_role");

                    List<String> updates = new ArrayList<>();
                    List<String> values = new ArrayList<>();
                    if (newUsername != null && !newUsername.isEmpty()) {
                        updates.add("user_name=?");
                        values.add(newUsername);
                    } else {
                        newUsername = oldUsername;
                    }
                    if (newPassword != null && !newPassword.isEmpty()) {
                        updates.add("password=?");
                        values.add(newPassword);
                    } else {
                        newPassword = oldPassword;
                    }
                    if (newRole != null && !newRole.isEmpty()) {
                        updates.add("user_role=?");
                        values.add(newRole);
                    } else {
                        newRole = oldRole;
                    }

                    if (!updates.isEmpty()) {
                        String sql = "UPDATE account SET " + String.join(", ", updates) + " WHERE user_name=?";
                        values.add(oldUsername);

                        updateStmt = conn.prepareStatement(sql);
                        for (int i = 0; i < values.size(); i++) {
                            updateStmt.setString(i + 1, values.get(i));
                        }
                        updateStmt.executeUpdate();

                        updatedUsers.add("Before - Username: " + oldUsername + ", Password: " + oldPassword + ", Role: " + oldRole +
                                         " | After - Username: " + newUsername + ", Password: " + newPassword + ", Role: " + newRole);
                    }
                }
                rs.close();
            }

            if (!errors.isEmpty()) {
                request.setAttribute("errorMessages", errors);
                request.getRequestDispatcher("update.jsp").forward(request, response);
                return;
            }

            conn.commit();
            request.setAttribute("updatedUsers", updatedUsers);
            request.getRequestDispatcher("result.jsp").forward(request, response);
            return;

        } catch (SQLException e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ignore) {}
            e.printStackTrace();
        } finally {
            try { if (selectStmt != null) selectStmt.close(); } catch (SQLException ignore) {}
            try { if (updateStmt != null) updateStmt.close(); } catch (SQLException ignore) {}
            try { if (conn != null) conn.close(); } catch (SQLException ignore) {}
        }

        response.sendRedirect("update.jsp");
    }
}
