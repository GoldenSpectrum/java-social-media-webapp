import connection.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection conn = DBConnection.connect();
             PreparedStatement stmt = conn.prepareStatement("SELECT password, user_role FROM account WHERE user_name = ?")) {

            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                String storedPassword = rs.getString("password");
                if (storedPassword.equals(password)) {
                    String role = rs.getString("user_role");
                    HttpSession session = request.getSession();
                    session.setAttribute("username", username);
                    session.setAttribute("role", role);

                    if ("user".equals(role)) {
                        response.sendRedirect("landing.jsp");
                    } else if ("admin".equals(role)||"super admin".equals(role)) {
                         response.sendRedirect("admin.jsp");
                    }
                } else {
                    response.sendRedirect("loginerror.jsp?error=Invalid password");
                }
            } else {
                response.sendRedirect("loginerror.jsp?error=Account does not exist");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("loginerror.jsp?error=Database error");
        }
    }
}
