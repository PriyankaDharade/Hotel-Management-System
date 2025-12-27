<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>New Bookings</title>
    <style>
        /* Your CSS styles here */
        body {
            background-image: url('https://images.unsplash.com/photo-1584132967334-10e028bd69f7?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8aG90ZWxzfGVufDB8fDB8fHww');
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

        .btn-container button {
            padding: 5px 10px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 style="text-align: center;">~~NEW BOOKINGS~~</h1>
        <table id="bookingTable">
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Check-in</th>
                <th>Check-out</th>
                <th>Adults</th>
                <th>Children</th>
                <th>Room Type</th>
                <th>Total Guests</th>
                <th>Price</th>
                <th>Actions</th>
            </tr>
            <% 
                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM form");
                    while(rs.next()) {
            %>
            <tr id="<%= rs.getString("name") %>">
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getDate("checkin") %></td>
                <td><%= rs.getDate("checkout") %></td>
                <td><%= rs.getInt("adult") %></td>
                <td><%= rs.getInt("child") %></td>
                <td><%= rs.getString("roomType") %></td>
                <td><%= rs.getInt("totalGuests") %></td>
                <td>RS.<%= rs.getInt("price") %></td>
                <td class="btn-container">
                    <button onclick="confirmBooking('<%= rs.getString("name") %>','<%= rs.getString("email") %>','<%= rs.getDate("checkin") %>','<%= rs.getDate("checkout") %>','<%= rs.getInt("adult") %>','<%= rs.getInt("child") %>','<%= rs.getString("roomType") %>','<%= rs.getInt("totalGuests") %>','<%= rs.getInt("price") %>')">Confirm</button>
                    <button onclick="deleteBooking('<%= rs.getString("name") %>')">Delete</button>
                </td>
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
    <script>
        function confirmBooking(name, email, checkin, checkout, adult, child, roomType, totalGuests, price) {
            // Send an AJAX request to the server to insert into 'confirmed_bookings' table
            var xhr = new XMLHttpRequest();
            xhr.open("POST", "confirmbooking.jsp", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function() {
                console.log("Ready state: " + xhr.readyState);
                console.log("Status: " + xhr.status);
                if (xhr.readyState === 4) {
                    console.log("Response: " + xhr.responseText);
                    if (xhr.status === 200) {
                        // Remove the confirmed booking row from the table
                        var row = document.getElementById(name);
                        if (row) {
                            row.parentNode.removeChild(row);
                        }
                    } else {
                        console.error("Error occurred while processing request.");
                    }
                }
            };
            // Construct the parameters
            var params = 'name=' + encodeURIComponent(name) +
                         '&email=' + encodeURIComponent(email) +
                         '&checkin=' + encodeURIComponent(checkin) +
                         '&checkout=' + encodeURIComponent(checkout) +
                         '&adult=' + encodeURIComponent(adult) +
                         '&child=' + encodeURIComponent(child) +
                         '&roomType=' + encodeURIComponent(roomType) +
                         '&totalGuests=' + encodeURIComponent(totalGuests) +
                         '&price=' + encodeURIComponent(price);
            xhr.send(params);
        }
        function deleteBooking(name) {
            var xhr = new XMLHttpRequest();
            xhr.open("POST", "deletebooking.jsp", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    var row = document.getElementById(name);
                    if (row) {
                        row.parentNode.removeChild(row);
                    }
                }
            };
            xhr.send("name=" + encodeURIComponent(name));
        }
    </script>
</body>
</html>
