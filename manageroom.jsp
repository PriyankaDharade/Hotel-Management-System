<%@ page import="java.io.ByteArrayOutputStream" %>
<%@ page import="java.io.InputStream" %>
<%@ page import="java.util.Base64" %>
<%@ page import="java.sql.*" %>
<%@ page import="h1.DB" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Manage Rooms</title>
        <style>
            /* Basic Reset */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            /* Global Styles */
            body {
                font-family: 'Poppins', sans-serif;
                background-color: yellow;
                color: #333;
                margin: 0;
            }

            header {
                background-color: darkcyan;
                color: black;
                padding: 20px;
                text-align: center;
                margin-bottom: 20px;
            }

            .table-container {
                max-width: 1500px;
                margin: 0 auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
                background-color: skyblue;
            }

            th, td {
                padding: 15px;
                border: 1px solid #333; /* Set border color to dark */
                text-align: center; /* Center align text */
                font-weight: bold; /* Make text bold */
            }

            th {
                background-color: lightcoral;
                color: black;
                text-transform: uppercase;
            }

            td {
                width: 15%; /* Adjust the width of the columns */
            }

            /* Adjust the width of the Description column */
            td.description {
                width: 25%; /* Adjust the width as needed */
                text-align: left; /* Align description text to left */
                white-space: pre-wrap; /* Preserve line breaks and wrap text */
            }

            /* Wider column for room image */
            td.room-image {
                width: 40%; /* Make the image column wider */
            }

            /* CSS for Manage Rooms page */
            .room-image img {
                max-width: 500px; /* Adjust the maximum width */
                height: auto; /* Maintain aspect ratio */
                display: block;
                margin: 0 auto;
            }


            /* Smaller width for price columns */
            td.price {
                width: 10%;
            }

            .btn {
                display: inline-block;
                padding: 8px 12px;
                margin: 5px;
                background-color: pink;
                color: black;
                text-decoration: none;
                border-radius: 3px;
                transition: background-color 0.3s;
            }

            .btn:hover {
                background-color: violet;
            }
        </style>
    </head>
    <body>
        <header>
            <h1>Manage Rooms</h1>
        </header>
        <section class="room-list" id="room-list">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Room Type</th>
                            <th>Description</th>
                            <th>Price (Adult)</th>
                            <th>Price (Child)</th>
                            <th>Image</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                Connection con = DB.getConnection();
                                Statement stmt = con.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT * FROM room");

                                while (rs.next()) {
                        %>
                        <tr>
                            <td><%= rs.getString("roomname")%></td>
                            <td><%= rs.getString("roomdescription")%></td>
                            <td>Rs <%= rs.getString("roomprice")%></td>
                            <td>Rs <%= rs.getString("roompricechild")%></td>
                            <td class="room-image"><img src="data:image/jpeg;base64,<%= Base64.getEncoder().encodeToString(rs.getBytes("roomimage"))%>" alt="Room Image"></td>
                            <td>
                                <a href="<%= "updateroom.jsp?roomName=" + rs.getString("roomname")%>" class="btn">Update</a> 
                                <a href="<%= "deleteroom.jsp?roomname=" + rs.getString("roomname")%>" class="btn">Delete</a>
                            </td>
                        </tr>
                        <%
                                }

                                con.close();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </section>
    </body>
</html>