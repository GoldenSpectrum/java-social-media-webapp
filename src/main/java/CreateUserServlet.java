import connection.DBConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/CreateUserServlet")
public class CreateUserServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        Connection conn = null;
        PreparedStatement checkStmt = null;
        PreparedStatement insertStmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.connect();

            checkStmt = conn.prepareStatement("SELECT user_name FROM account WHERE user_name = ?");
            checkStmt.setString(1, username);
            rs = checkStmt.executeQuery();

            if (rs.next()) { 
                request.setAttribute("errorMessage", "Username already exists. Please choose another.");
                

                response.resetBuffer();
                
                request.getRequestDispatcher("create.jsp").forward(request, response);
                return; 
            }

            insertStmt = conn.prepareStatement("INSERT INTO account (user_name, password, user_role) VALUES (?, ?, ?)");
            insertStmt.setString(1, username);
            insertStmt.setString(2, password);
            insertStmt.setString(3, role);
            insertStmt.executeUpdate();

            response.sendRedirect("admin.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error occurred. Please try again.");
            request.getRequestDispatcher("create.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException ignore) {}
            try { if (checkStmt != null) checkStmt.close(); } catch (SQLException ignore) {}
            try { if (insertStmt != null) insertStmt.close(); } catch (SQLException ignore) {}
            try { if (conn != null) conn.close(); } catch (SQLException ignore) {}
        }
    }
}
