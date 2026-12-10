import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/FollowServlet")
public class FollowServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        String followUsername = request.getParameter("followUsername");

        System.out.println("FollowServlet started"); // Debug log

        if (username == null || followUsername == null || username == followUsername || followUsername.trim().isEmpty()) {
            System.out.println("Invalid input detected");
            response.sendRedirect("users.jsp?error=Invalid input");
            return;
        }

        Connection conn = null;
        PreparedStatement checkUserStmt = null, checkFollowStmt = null, updateStmt = null;
        ResultSet rs = null;

        try {
            System.out.println("Connecting to database...");
            conn = DBConnection.connect();
            
            if (conn == null) {
                System.out.println("Database connection failed");
                response.sendRedirect("users.jsp?error=Database connection failed");
                return;
            }

            System.out.println("Checking if user exists: " + followUsername);
            checkUserStmt = conn.prepareStatement("SELECT user_name FROM account WHERE user_name = ?");
            checkUserStmt.setString(1, followUsername);
            rs = checkUserStmt.executeQuery();

            if (!rs.next()) {
                System.out.println("User does not exist");
                response.sendRedirect("users.jsp?error=User does not exist");
                return;
            }
            rs.close(); 
            checkUserStmt.close(); 

            System.out.println("Fetching follow list for: " + username);
            checkFollowStmt = conn.prepareStatement("SELECT follow1, follow2, follow3 FROM follows WHERE user_name = ?");
            checkFollowStmt.setString(1, username);
            rs = checkFollowStmt.executeQuery();

            if (rs.next()) {
                String[] follows = {rs.getString("follow1"), rs.getString("follow2"), rs.getString("follow3")};
                rs.close();
                checkFollowStmt.close();

                for (String follow : follows) {
                    if (followUsername.equals(follow)) {
                        System.out.println("Already following this user");
                        response.sendRedirect("users.jsp?error=Already following this user");
                        return;
                    }
                }

                for (int i = 0; i < 3; i++) {
                    if (follows[i] == null) {
                        follows[i] = followUsername;

                        System.out.println("Updating follows...");
                        updateStmt = conn.prepareStatement("UPDATE follows SET follow1=?, follow2=?, follow3=? WHERE user_name=?");
                        for (int j = 0; j < 3; j++) {
                            updateStmt.setString(j + 1, follows[j]);
                        }
                        updateStmt.setString(4, username);
                        updateStmt.executeUpdate();
                        updateStmt.close();

                        System.out.println("Follow successful: " + followUsername);
                        response.sendRedirect("users.jsp?success=Followed " + followUsername);
                        return;
                    }
                }

                System.out.println("Follow limit reached");
                response.sendRedirect("users.jsp?error=Follow limit reached");
                return;
            } else {
                rs.close();
                checkFollowStmt.close();

                System.out.println("Inserting new follow record...");
                updateStmt = conn.prepareStatement("INSERT INTO follows (user_name, follow1) VALUES (?, ?)");
                updateStmt.setString(1, username);
                updateStmt.setString(2, followUsername);
                updateStmt.executeUpdate();
                updateStmt.close();

                System.out.println("Follow successful: " + followUsername);
                response.sendRedirect("users.jsp?success=Followed " + followUsername);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("SQL Exception occurred: " + e.getMessage());
            response.sendRedirect("users.jsp?error=Database error");
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException ignore) {}
            try { if (checkUserStmt != null) checkUserStmt.close(); } catch (SQLException ignore) {}
            try { if (checkFollowStmt != null) checkFollowStmt.close(); } catch (SQLException ignore) {}
            try { if (updateStmt != null) updateStmt.close(); } catch (SQLException ignore) {}
            try { if (conn != null) conn.close(); } catch (SQLException ignore) {}
        }
    }
}
