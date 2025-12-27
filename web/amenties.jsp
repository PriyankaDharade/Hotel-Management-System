<%@page import="java.util.Base64"%>
<%@ page import="java.sql.*" %>
<%@ page import="h1.DB"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Amenities</title>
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
            background-color: lightcoral;
            color: #333;
            margin: 0;
        }

        header {
            background-color: darkcyan;
            color: black;
            padding: 20px;
            text-align: center;
        }

        .amenities {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            margin-top: 20px;
        }

        .amenity {
            width: 30%; /* Each amenity takes up 30% of the container */
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #ddd; /* Add border for each amenity */
            border-radius: 5px; /* Add border radius */
            padding: 10px; /* Add padding */
        }

        .amenity img {
            max-width: 100%;
            height: auto;
            border-radius: 5px;
        }

        .amenity-name {
            margin-top: 5px;
            color: black;
            font-weight: bold;
            font-size: 20px;
        }
    </style>
</head>
<body>
    <header>
        <h1>~~OUR AMENITIES~~</h1>
    </header>
    <section class="amenities" id="amenities">
        <% 
            try {
                Connection con = DB.getConnection();
                Statement stmt = con.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM facility");

                while (rs.next()) {
        %>
                    <div class="amenity">
                        <img src="data:image/jpeg;base64,<%= Base64.getEncoder().encodeToString(rs.getBytes("facilityimage")) %>" alt="Amenity Image">
                        <div class="amenity-name"><%= rs.getString("facilityname") %></div>
                    </div>
        <%
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </section>
</body>
</html>
