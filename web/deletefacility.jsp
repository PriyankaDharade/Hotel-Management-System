<%-- 
    Document   : deletefacility
    Created on : Feb 5, 2024, 2:57:39 PM
    Author     : Aishwarya
--%>

<%@page import="java.sql.*"%>
<%@ page import="h1.DB"%>
<%
    String facilityName = request.getParameter("facilityName");
    
    try {
        Connection con = DB.getConnection();
        String query = "DELETE FROM facility WHERE facilityname=?";
        PreparedStatement pstmt = con.prepareStatement(query);
        pstmt.setString(1, facilityName);
        pstmt.executeUpdate();
        con.close();
        
        response.sendRedirect("managefacility.jsp"); // Redirect back to your manage facilities page after deletion
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
