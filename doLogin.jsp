<%-- 
    Document   : doLogin
    Created on : 12 May 2026, 1:57:58 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    String dbUrl = "jdbc:mysql://localhost:3306/CSA3203";
    String dbUser = "root";
    String dbPass = "admin";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
        
        String sql = "SELECT * FROM userprofile WHERE username = ? AND password = ?";
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, user);
        pstmt.setString(2, pass);
        
        ResultSet rs = pstmt.executeQuery();
        
        if(rs.next()) {
            // Validation succeeds: Store info in session and redirect to main.jsp
            session.setAttribute("loggedUser", rs.getString("username"));
            session.setAttribute("firstName", rs.getString("firstname"));
            session.setAttribute("lastName", rs.getString("lastname"));
            
            response.sendRedirect("main.jsp");
        } else {
            // Validation fails: Redirect to login with error message
            response.sendRedirect("login.jsp?error=Invalid username or password..!");
        }
        
        rs.close();
        pstmt.close();
        conn.close();
    } catch (Exception e) {
        out.println("Error connecting to database: " + e.getMessage());
    }
%>
