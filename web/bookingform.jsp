<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Confirmation</title>
</head>
<body>
<%
try {
    String Name = request.getParameter("name");
    String Email = request.getParameter("email");
    java.sql.Date checkin = java.sql.Date.valueOf(request.getParameter("checkin"));
    java.sql.Date checkout = java.sql.Date.valueOf(request.getParameter("checkout"));
    int Adult =  Integer.parseInt(request.getParameter("adult"));
    int Child =  Integer.parseInt(request.getParameter("child"));   
    String Type = request.getParameter("roomType");
    int Total =  Integer.parseInt(request.getParameter("totalGuests"));
    int Price =  Integer.parseInt(request.getParameter("price"));
    
    Class.forName("org.apache.derby.jdbc.ClientDriver");
    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
    PreparedStatement addpst = con.prepareStatement("INSERT INTO form (name, email, checkin, checkout, adult, child, roomType, totalGuests, price) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");

    addpst.setString(1, Name);
    addpst.setString(2, Email);
    addpst.setDate(3, checkin);
    addpst.setDate(4, checkout);
    addpst.setInt(5, Adult);
    addpst.setInt(6, Child);
    addpst.setString(7, Type);
    addpst.setInt(8, Total);
    addpst.setInt(9, Price);

    int i = addpst.executeUpdate();
    if (i > 0) {
        // Store data in session
        session.setAttribute("name", Name);
        session.setAttribute("email", Email);
        session.setAttribute("checkin", checkin);
        session.setAttribute("checkout", checkout);
        session.setAttribute("adult", Adult);
        session.setAttribute("child", Child);
        session.setAttribute("roomType", Type);
        session.setAttribute("totalGuests", Total);
        session.setAttribute("price", Price);
        
        // Commit the transaction
        con.commit();
        
        // Redirect to payment.html for payment confirmation
        response.sendRedirect("payment.html?price=" + Price);
    } else {
        out.print("Failed to insert data");
    }

    con.close();
} catch (Exception e) {
    e.printStackTrace();
    // Include the out object for printing exception details
    out.print("Exception: " + e.getMessage());
}
%>

</body>
</html>
