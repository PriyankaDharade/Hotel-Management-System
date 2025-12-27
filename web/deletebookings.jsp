<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Deleted Bookings</title>
    <style>
        /* Your CSS styles here */
        body {
            background-image: url('https://images.pexels.com/photos/189296/pexels-photo-189296.jpeg?cs=srgb&dl=pexels-donald-tong-189296.jpg&fm=jpg');
            background-size: cover; /* Adjust the background size as needed */
            background-repeat: no-repeat; /* Prevent background image from repeating */
            background-attachment: fixed; /* Keep background image fixed while scrolling */
            font-family: Arial, sans-serif; /* Example font family */
            color: #333; /* Example text color */
            margin: 0; /* Remove default margin */
            padding: 0; /* Remove default padding */
        }

        .container {
            width: 80%;
            margin: 20px auto; /* Center the container */
            background-color: rgba(255, 255, 255, 0.8); /* Example background color with transparency */
            padding: 20px;
            border-radius: 10px; /* Example border radius */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            /* Add other table styles as needed */
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: green;
            color: white; /* Example text color for table header */
        }

        tr:hover {
            background-color: #f5f5f5;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 style="text-align: center;">~~DELETED BOOKINGS~~</h1>
        <table>
            <tr>
                <th>Name</th>
                 <th>Action</th>
                <!-- Add other columns if needed -->
            </tr>
            <% 
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM deletebooking");
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td>Deleted</td> <!-- Display 'Confirmed' status -->
                <!-- Add other columns if needed -->
            </tr>
            <% 
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("An error occurred: " + e.getMessage());
                }
            %>
        </table>
    </div>
</body>
</html>
