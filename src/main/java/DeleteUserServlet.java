import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String[] usernames = request.getParameterValues("usernames");
        List<String> deletedUsers = new ArrayList<>();
        String message;

        if (usernames == null || usernames.length == 0) {
            message = "No users selected for deletion.";
            request.setAttribute("message", message);
            RequestDispatcher dispatcher = request.getRequestDispatcher("result.jsp");
            dispatcher.forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement updateFollowsStmt = null;
        PreparedStatement deleteUserStmt = null;

        try {
            conn = DBConnection.connect();
            conn.setAutoCommit(false); 

            updateFollowsStmt = conn.prepareStatement(
                "UPDATE follows SET " +
                "follow1 = CASE WHEN follow1 = ? THEN NULL ELSE follow1 END, " +
                "follow2 = CASE WHEN follow2 = ? THEN NULL ELSE follow2 END, " +
                "follow3 = CASE WHEN follow3 = ? THEN NULL ELSE follow3 END"
            );

            deleteUserStmt = conn.prepareStatement("DELETE FROM account WHERE user_name=?");

            for (String username : usernames) {
                updateFollowsStmt.setString(1, username);
                updateFollowsStmt.setString(2, username);
                updateFollowsStmt.setString(3, username);
                updateFollowsStmt.executeUpdate();

                deleteUserStmt.setString(1, username);
                int affectedRows = deleteUserStmt.executeUpdate();

                if (affectedRows > 0) {
                    deletedUsers.add(username);
                }
            }

            conn.commit(); 

            if (deletedUsers.isEmpty()) {
                message = "No users were deleted.";
            } else {
                message = "Deleted Users: " + String.join(", ", deletedUsers);
            }

        } catch (SQLException e) {
            if (conn != null) try { conn.rollback(); } catch (SQLException ignore) {} // Rollback if error occurs
            message = "Error deleting users: " + e.getMessage();
            e.printStackTrace();
        } finally {
            if (updateFollowsStmt != null) try { updateFollowsStmt.close(); } catch (SQLException ignore) {}
            if (deleteUserStmt != null) try { deleteUserStmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }


        request.setAttribute("message", message);
        RequestDispatcher dispatcher = request.getRequestDispatcher("result.jsp");
        dispatcher.forward(request, response);
    }
}
