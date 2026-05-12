<%-- 
    Document   : processUser
    Created on : 12 May 2026, 1:57:31 pm
    Author     : USER
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Status</title>
    <style>
        body { font-family: sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .container { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); width: 320px; text-align: center; }
        .msg { padding: 10px; border-radius: 4px; margin-bottom: 10px; }
        .success { background-color: #d4edda; color: #155724; }
        .error { background-color: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    <div class="container">
    <%
            String user = request.getParameter("username");
            String pass = request.getParameter("password");
            String fname = request.getParameter("firstname");
            String lname = request.getParameter("lastname");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "admin");
                String sql = "INSERT INTO userprofile VALUES (?, ?, ?, ?)";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, user);
                pstmt.setString(2, pass);
                pstmt.setString(3, fname);
                pstmt.setString(4, lname);
                
                pstmt.executeUpdate();
                out.println("<div class='msg success'>User successfully registered!</div>");
                
                pstmt.close();
                conn.close();
            } catch (Exception e) {
                out.println("<div class='msg error'>Error: " + e.getMessage() + "</div>");
            }
        %>
        <a href="login.jsp">Go to login</a>
    </div>
</body>
</html>