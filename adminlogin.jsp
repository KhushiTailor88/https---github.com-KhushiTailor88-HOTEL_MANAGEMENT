<%@ page import="java.sql.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session check
    String userEmail = (String) session.getAttribute("email");
    if(userEmail == null){
        response.sendRedirect("log.jsp"); // redirect to login if not logged in
        return;
    }

    // Optional: Add admin-only access check
    // if(!userEmail.equals("admin@hotel.com")) {
    //     out.println("<h3>Access Denied. Only admin can view this page.</h3>");
    //     return;
    // }

    // Database connection details
    String dbURL = "jdbc:mysql://localhost:3306/db";
    String dbUser = "root";
    String dbPass = ""; // change this
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
%>

<html>
<head>
    <title>Admin - Employee Details</title>
    <style>
        body { font-family: Arial; background-color: #f4f4f4; padding: 20px; }
        table { width: 90%; margin: auto; border-collapse: collapse; background-color: white; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
        th { background-color: #333; color: white; }
        h2 { text-align: center; }
    </style>
</head>
<body>
    <h2>Employee Details</h2>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
            stmt = conn.createStatement();
            String sql = "SELECT * FROM employee";
            rs = stmt.executeQuery(sql);
    %>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Position</th>
                <th>Phone</th>
            </tr>
            <%
                while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("position") %></td>
                <td><%= rs.getString("phone") %></td>
            </tr>
            <%
                }
            %>
        </table>
    <%
        } catch(Exception e) {
            out.println("<p>Error: " + e.getMessage() + "</p>");
        } finally {
            try { if(rs != null) rs.close(); } catch(Exception e) {}
            try { if(stmt != null) stmt.close(); } catch(Exception e) {}
            try { if(conn != null) conn.close(); } catch(Exception e) {}
        }
    %>
</body>
</html>
