<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    Long contact = Long.parseLong(request.getParameter("contact")); // Parse as Long directly
    String message = request.getParameter("message");

    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
        PreparedStatement pst = con.prepareStatement("INSERT INTO visit (name, email, contact, message) VALUES (?, ?, ?, ?)");

        pst.setString(1, name);
        pst.setString(2, email);
        pst.setLong(3, contact);
        pst.setString(4, message);

        int i = pst.executeUpdate();
        if (i > 0) {
            response.sendRedirect("visitus.html"); // Redirect to a success page
        } else {
            out.print("Failed to insert data");
        }

        con.close();
    } catch (Exception e) {
        e.printStackTrace();
        out.print("Exception: " + e.getMessage());
    }
%>
