<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="styles.css">
        <title>Help</title>
        <style>
            .message {
                font-size: 16px;
                font-weight: bold;
                margin-bottom: 15px;
                text-align: center;
            }
            .success {
                color: green !important;
            }
            .error {
                color: red !important;
            }
        </style>
    </head>
    <body>
        <div class="containergeneric">
            
            <h2>Contact Admin</h2>
            
            <% String successMsg = request.getParameter("success"); %>
            <% if (successMsg != null) { %>
                <p class="message success"><%= successMsg %></p>
            <% } %>
            
            <% String errorMsg = request.getParameter("error"); %>
            <% if (errorMsg != null) { %>
                <p class="message error"><%= errorMsg %></p>
            <% } %>

            <form action="HelpServlet" method="post">
                <textarea name="message" placeholder="Write your message..." required></textarea>
                <button type="submit">Send</button>
            </form>
            <a href="landing.jsp">Back to Home</a>
        </div>
    </body>
</html>
