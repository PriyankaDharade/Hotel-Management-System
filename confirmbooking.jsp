<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    // Get the parameters from the request
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String checkin = request.getParameter("checkin");
    String checkout = request.getParameter("checkout");
    int adult = Integer.parseInt(request.getParameter("adult"));
    int child = Integer.parseInt(request.getParameter("child"));
    String roomType = request.getParameter("roomType");
    int totalGuests = Integer.parseInt(request.getParameter("totalGuests"));
    int price = Integer.parseInt(request.getParameter("price"));

    Connection con = null;
    PreparedStatement pstmt = null;
    try {
        // Establish database connection
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");

        // Insert into 'confirmed_bookings' table
        String sql = "INSERT INTO confirmed_bookings (name, email, checkin, checkout, adult, child, roomType, totalGuests, price) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        pstmt = con.prepareStatement(sql);
        pstmt.setString(1, name);
        pstmt.setString(2, email);
        pstmt.setString(3, checkin);
        pstmt.setString(4, checkout);
        pstmt.setInt(5, adult);
        pstmt.setInt(6, child);
        pstmt.setString(7, roomType);
        pstmt.setInt(8, totalGuests);
        pstmt.setInt(9, price);
        int rowsAffected = pstmt.executeUpdate();

        if (rowsAffected > 0) {
            // Successful insertion
            out.println("Booking confirmed successfully!");
        } else {
            out.println("Failed to confirm booking.");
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
