<%@page import="org.hibernate.validator.constraints.Email"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Payment</title>
</head>
<body>
<%
    String Name = request.getParameter("name");
    int Cardno = Integer.parseInt(request.getParameter("cardno"));
    int Year = Integer.parseInt(request.getParameter("years"));   
    int Cvv = Integer.parseInt(request.getParameter("cvv"));
    int Amount = Integer.parseInt(request.getParameter("amount"));

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
        PreparedStatement addpst = con.prepareStatement("INSERT INTO payment (name, cardno, years, cvv, amount) VALUES (?, ?, ?, ?, ?)");

        addpst.setString(1, Name);
        addpst.setInt(2, Cardno);
        addpst.setInt(3, Year);
        addpst.setInt(4, Cvv);
        addpst.setInt(5, Amount);

        addpst.executeUpdate();

        con.close();
        // Your existing code to insert payment information into the database

        // Redirect to invoice.jsp after successful payment processing
        response.sendRedirect("invoice.jsp");
    } catch (Exception e) {
        out.println("An error occurred: " + e.getMessage());
    }
%>
   
</body>
</html>
