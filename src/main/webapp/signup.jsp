<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Sign Up</title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <body>
        <div class="containergeneric">
            <h2>Sign Up</h2>
                
            <% String message = (String) request.getAttribute("message");
           if (message != null) { %>
            <p style="color: green;"><%= message %></p>
        <% } %>
        
            <form action="SignupServlet" method="post">
                <label>Username:</label>
                <input type="text" name="username" required>

                <label>Password:</label>
                <input type="password" name="password" required>

                <button type="submit">Sign Up</button>
            </form>

            <p>Already have an account? <a href="login.jsp">Login here</a></p>
        </div>
    </body>
</html>
