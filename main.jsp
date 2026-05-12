<%-- 
    Document   : main
    Created on : 12 May 2026, 1:58:15 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if(session.getAttribute("loggedUser") == null) { 
    response.sendRedirect("login.jsp"); }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body { 
            font-family: 'Arial', sans-serif; background-color: #f0f4f8; display: flex; justify-content: center; padding-top: 100px;
        }
        .form-container { 
            background: white; padding: 40px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 400px;
        }
        h2 { color: #1a3c5e; text-align: center; }
        .info { background: #f9f9f9; padding: 20px; border-radius: 5px; border-left: 5px solid #4da3ff; }
        .logout { display: block; text-align: center; margin-top: 20px; color: #d9534f; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>User Profile</h2>
        <div class="info">
            <p><strong>Username:</strong> <%= session.getAttribute("loggedUser") %></p>
            <p><strong>First Name:</strong> <%= session.getAttribute("firstName") %></p>
            <p><strong>Last Name:</strong> <%= session.getAttribute("lastName") %></p>
        </div>
        <a href="login.jsp" class="logout" onclick="<% session.invalidate(); %>">Logout</a>
    </div>
</body>
</html>