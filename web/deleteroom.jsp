<%-- 
    Document   : deleteroom
    Created on : Feb 5, 2024, 2:57:39 PM
    Author     : Aishwarya
--%>

<%@page import="java.sql.*"%>
<%@ page import="h1.DB"%>
<%
    String roomName = request.getParameter("roomname");
    
    try {
        Connection con = DB.getConnection();
        String query = "DELETE FROM room WHERE roomname=?";
        PreparedStatement pstmt = con.prepareStatement(query);
        pstmt.setString(1, roomName);
        pstmt.executeUpdate();
        con.close();
        
        response.sendRedirect("manageroom.jsp"); // Redirect back to your rooms page after deletion
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
