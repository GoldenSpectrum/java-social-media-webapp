import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/PostServlet")
public class PostServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        String newPost = request.getParameter("newPost");

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        PreparedStatement updateStmt = null;
        PreparedStatement insertStmt = null;

        try {
            conn = DBConnection.connect();
            stmt = conn.prepareStatement("SELECT post1 FROM posts WHERE user_name = ?");
            stmt.setString(1, username);
            rs = stmt.executeQuery();

            if (rs.next()) {
                updateStmt = conn.prepareStatement("UPDATE posts SET post5=post4, post4=post3, post3=post2, post2=post1, post1=? WHERE user_name=?");
                updateStmt.setString(1, newPost);
                updateStmt.setString(2, username);
                updateStmt.executeUpdate();
            } else {
                insertStmt = conn.prepareStatement("INSERT INTO posts (user_name, post1) VALUES (?, ?)");
                insertStmt.setString(1, username);
                insertStmt.setString(2, newPost);
                insertStmt.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (stmt != null) try { stmt.close(); } catch (SQLException ignore) {}
            if (updateStmt != null) try { updateStmt.close(); } catch (SQLException ignore) {}
            if (insertStmt != null) try { insertStmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }

        response.sendRedirect("profile.jsp");
    }
}

