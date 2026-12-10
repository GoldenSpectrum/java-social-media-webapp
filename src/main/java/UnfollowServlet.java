import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/UnfollowServlet")
public class UnfollowServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        int unfollowIndex = Integer.parseInt(request.getParameter("unfollowIndex")) - 1;

        if (username == null || unfollowIndex < 0 || unfollowIndex > 2) {
            response.sendRedirect("users.jsp?error=Invalid request");
            return;
        }

        Connection conn = null;
        PreparedStatement checkStmt = null, updateStmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.connect();
            checkStmt = conn.prepareStatement("SELECT follow1, follow2, follow3 FROM follows WHERE user_name = ?");
            checkStmt.setString(1, username);
            rs = checkStmt.executeQuery();

            if (rs.next()) {
                String[] follows = {rs.getString("follow1"), rs.getString("follow2"), rs.getString("follow3")};

                if (follows[unfollowIndex] == null) {
                    response.sendRedirect("users.jsp?error=Invalid follow selection");
                    return;
                }

                follows[unfollowIndex] = null;
                for (int i = unfollowIndex; i < 2; i++) {
                    follows[i] = follows[i + 1];
                    follows[i + 1] = null;
                }

                updateStmt = conn.prepareStatement("UPDATE follows SET follow1=?, follow2=?, follow3=? WHERE user_name=?");
                for (int i = 0; i < 3; i++) {
                    updateStmt.setString(i + 1, follows[i]);
                }
                updateStmt.setString(4, username);
                updateStmt.executeUpdate();

                response.sendRedirect("users.jsp?success=Unfollowed successfully");
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("users.jsp?error=Database error");
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (checkStmt != null) try { checkStmt.close(); } catch (SQLException ignore) {}
            if (updateStmt != null) try { updateStmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }
    }
}
