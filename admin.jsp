<%
    String role = (String) session.getAttribute("Role");
    if (!"admin".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<html>
<head><title>Admin Dashboard</title>
<link rel="stylesheet" href="style.css">
<style>
    body{
        background-image: url(images/adminpic);
        
    }
    h2{
        text-align: center;
    }
    p{
        text-align: center;
    }
</style></head>
<body>
    <h2>Welcome Admin: <%= session.getAttribute("User_name") %></h2>
    <p>This is your admin dashboard.</p>
    <div id="header">
        <div id="navigation">
            <ul><li>
                <a href="employee.jsp" class="btn">View Employee Table</a>

            </li>
            <li>
                <a href="booking.jsp">Room booking</a>

            </li>
            <li>
                <a href="food.jsp">Food details</a>

            </li></ul>
        </div>
    </div>
</body>
</html>
