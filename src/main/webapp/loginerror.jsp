<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Login Error</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="containergeneric">
        <h2>Login Failed</h2>
        <p style="color: red; margin-bottom:15px;font-size:18px;">
            <%
                String error = request.getParameter("error");
                if (error != null) {
                    out.print(error);
                } else {
                    out.print("An unknown error occurred.");
                }
            %>
        </p>
        <a href="login.jsp">Back to Login</a>
    </div>
</body>
</html>
