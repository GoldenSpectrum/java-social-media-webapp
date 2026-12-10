<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Operation Result</title>
    <style>
         body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            width: 80%;
            max-width: 800px;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        h2, h3 {
            margin-bottom: 15px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }
        th, td {
            padding: 10px;
            border: 1px solid black;
            text-align: center;
        }
        .message {
            font-size: 16px;
            color: green;
            margin-bottom: 15px;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .back-link:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Operation Result</h2>

    <h3>Deleted Users</h3>
        <p class="message" style="<%= (request.getAttribute("message") == null) ? "color: black;" : "color: black;" %>">
    <%= (request.getAttribute("message") != null) ? request.getAttribute("message") : "No users were deleted." %>
</p>

    <h3>Updated Users</h3>
    <%
        List<String> updatedUsers = (List<String>) request.getAttribute("updatedUsers");
        if (updatedUsers != null && !updatedUsers.isEmpty()) {
    %>
        <table>
            <tr><th>Before & After Update</th></tr>
            <%
                for (String userUpdate : updatedUsers) {
            %>
                <tr><td><%= userUpdate %></td></tr>
            <%
                }
            %>
        </table>
    <% } else { %>
        <p>No users were updated.</p>
    <% } %>

    <a href="admin.jsp" class="back-link">Back to Admin Panel</a>
</div>

</body>
</html>
