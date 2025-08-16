<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<html>
<head>
    <title>Add Employee</title>
    <style>
        body { font-family: Arial; background-color: #f0f0f0; padding: 20px; }
        form { background-color: white; padding: 20px; width: 400px; margin: auto; border-radius: 10px; box-shadow: 0 0 10px gray; }
        input[type="text"], input[type="email"] { width: 100%; padding: 8px; margin: 10px 0; }
        input[type="submit"] { padding: 10px 20px; background-color: #28a745; color: white; border: none; cursor: pointer; }
        h2 { text-align: center; }
    </style>
</head>
<body>

<h2>Add New Employee</h2>

<form method="post">
    Name: <input type="text" name="name" required><br>
    Email: <input type="email" name="email" required><br>
    Position: <input type="text" name="position" required><br>
    Phone: <input type="text" name="phone" required><br>
    <input type="submit" value="Add Employee">
</form>

<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String position = request.getParameter("position");
    String phone = request.getParameter("phone");

    if(name != null && email != null && position != null && phone != null){
        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to the database
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/db", "root", "");

            // Prepare SQL insert statement
            String sql = "INSERT INTO employee (name, email, position, phone) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, position);
            ps.setString(4, phone);

            // Execute the insert
            ps.executeUpdate();

            out.println("<p style='color:green; text-align:center;'>Employee added successfully!</p>");

            ps.close();
            conn.close();
        } catch(Exception e) {
            out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
        }
    }
%>

</body>
</html>
