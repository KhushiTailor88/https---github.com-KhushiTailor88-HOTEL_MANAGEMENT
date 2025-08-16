<%@ page import="java.sql.*" %>
<%
    int bookingId = Integer.parseInt(request.getParameter("bookingId"));
    int roomId = Integer.parseInt(request.getParameter("roomId"));
    String message = "";

    Connection conn = null;
    PreparedStatement pst1 = null;
    PreparedStatement pst2 = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/", "root", "");

        // Set room available
        pst1 = conn.prepareStatement("UPDATE rooms SET status = 'Available' WHERE room_id = ?");
        pst1.setInt(1, roomId);
        pst1.executeUpdate();

        // Set booking completed
        pst2 = conn.prepareStatement("UPDATE bookings SET status = 'Completed' WHERE booking_id = ?");
        pst2.setInt(1, bookingId);
        pst2.executeUpdate();

        message = "✅ Room " + roomId + " has been checked out successfully.";

    } catch (Exception e) {
        message = "❌ Error: " + e.getMessage();
    } finally {
        try { if (pst1 != null) pst1.close(); } catch (Exception e) {}
        try { if (pst2 != null) pst2.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>

<html>
<head>
    <title>Check Out</title>
</head>
<body>
    <h2 style="text-align:center;"><%= message %></h2>
    <p style="text-align:center;"><a href="rooms.jsp">⬅ Back to Rooms</a></p>
</body>
</html>