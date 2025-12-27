<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    // Get the parameter from the request
    String name = request.getParameter("name");

    Connection con = null;
    PreparedStatement pstmt = null;
    try {
        // Establish database connection
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");

        // Delete from 'form' table
        String deleteSql = "DELETE FROM form WHERE name = ?";
        pstmt = con.prepareStatement(deleteSql);
        pstmt.setString(1, name);
        int rowsDeleted = pstmt.executeUpdate();

        if (rowsDeleted > 0) {
            // Insert into 'deleted_bookings' table
            String insertSql = "INSERT INTO deletebooking (name) VALUES (?)";
            pstmt = con.prepareStatement(insertSql);
            pstmt.setString(1, name);
            int rowsInserted = pstmt.executeUpdate();

            if (rowsInserted > 0) {
                out.println("Booking deleted and moved to 'deletebooking' successfully!");
            } else {
                out.println("Failed to move deleted booking to 'deletebooking'.");
            }
        } else {
            out.println("Failed to delete booking from 'form' table.");
        }
    } catch (Exception e) {
        out.println("An error occurred: " + e.getMessage());
    } finally {
        // Close resources
        try {
            if (pstmt != null) pstmt.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            out.println("An error occurred while closing resources: " + e.getMessage());
        }
    }
%>
