<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Total Bookings</title>
</head>
<body>
<%
try {
    // Establishing database connection
    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
    
    // Query to count bookings
    PreparedStatement countPst = con.prepareStatement("SELECT COUNT(*) AS totalBookings FROM form");
    ResultSet rs = countPst.executeQuery();
    
    int totalBookings = 0;
    
    // Fetching the count of bookings
    if(rs.next()) {
        totalBookings = rs.getInt("totalBookings");
    }
    
    // Closing the result set and prepared statement
    rs.close();
    countPst.close();
    
    // Displaying the total bookings count
    out.print("<h1><center>Total Bookings: " + totalBookings + "</center></h1>");
    
    con.close(); // Closing database connection
} catch (Exception e) {
    e.printStackTrace();
    // Include the out object for printing exception details
    out.print("Exception: " + e.getMessage());
}
%>
</body>
</html>
