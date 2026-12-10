import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/DeletePostServlet")
public class DeletePostServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        int postIndex = Integer.parseInt(request.getParameter("postIndex"));

        Connection conn = null;
        PreparedStatement stmt = null;
        PreparedStatement updateStmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.connect();
            stmt = conn.prepareStatement("SELECT post1, post2, post3, post4, post5 FROM posts WHERE user_name = ?");
            stmt.setString(1, username);
            rs = stmt.executeQuery();

            if (rs.next()) {
                String[] posts = {rs.getString("post1"), rs.getString("post2"),
                    rs.getString("post3"), rs.getString("post4"), rs.getString("post5")};

                posts[postIndex - 1] = null;

                updateStmt = conn.prepareStatement(
                        "UPDATE posts SET post1=?, post2=?, post3=?, post4=?, post5=? WHERE user_name=?");

                for (int i = 0; i < 5; i++) {
                    updateStmt.setString(i + 1, posts[i]);
                }
                updateStmt.setString(6, username);
                updateStmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
            if (updateStmt != null) try { updateStmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }

        response.sendRedirect("profile.jsp");
    }
}
