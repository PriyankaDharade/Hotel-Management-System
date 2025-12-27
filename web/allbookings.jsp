<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Bookings</title>
    <style>
        /* CSS styles for the table */
        body {
            background: -webkit-linear-gradient(left, #E10078, #5DC0CD);
            background: linear-gradient(to right, #E10078, #5DC0CD);
            font-family: 'popins', sans-serif;
        }

        h1 {
            font-size: 30px;
            color: black;
            text-transform: uppercase;
            font-weight: 300;
            text-align: center;
            margin-bottom: 15px;
        }

        section {
            margin: 50px;
        }

        .tbl-header {
            background-color: rgba(255,255,255,0.3);
        }

        .tbl-content {
            height: 500px;
            overflow-x: auto;
            margin-top: 0px;
            border: 1px solid rgba(255,255,255,0.3);
        }

        table {
            width: 100%;
            table-layout: fixed;
        }

        th {
            padding: 20px 15px;
            text-align: left;
            font-weight:700;
            font-size: 15px;
            color: #fff;
            text-transform: uppercase;
        }

        td {
            padding: 20px;
            text-align: left;
            vertical-align: middle;
            font-weight: 700;
            font-size: 15px;
            color: black;
            border-bottom: solid 1px rgba(255,255,255,0.1);
        }

        /* Adjust the width of the Email column */
        th:nth-child(2),
        td:nth-child(2) {
            width: 20%; /* Adjust the width as needed */
        }

        .made-with-love {
            margin-top: 40px;
            padding: 10px;
            clear: left;
            text-align: center;
            font-size: 10px;
            font-family: arial;
            color: #fff;
        }

        .made-with-love i {
            font-style: normal;
            color: #F50057;
            font-size: 14px;
            position: relative;
            top: 2px;
        }

        .made-with-love a {
            color: #fff;
            text-decoration: none;
        }

        .made-with-love a:hover {
            text-decoration: underline;
        }

        ::-webkit-scrollbar {
            width: 6px;
        }

        ::-webkit-scrollbar-track {
            -webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0.3); 
        }

        ::-webkit-scrollbar-thumb {
            -webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0.3); 
        }
    </style>
</head>
<body>
    <h1>All Bookings</h1>
    <section>
        <div class="tbl-header">
            <table>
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
                    <th>Status</th> <!-- New Column -->
                </tr>
            </table>
        </div>
        <div class="tbl-content">
            <table>
                <% 
                    try {
                        Class.forName("org.apache.derby.jdbc.ClientDriver");
                        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/hms-project", "root", "root");
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM confirmed_bookings");
                        while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getDate("checkin") %></td>
                    <td><%= rs.getDate("checkout") %></td>
                    <td><%= rs.getInt("adult") %></td>
                    <td><%= rs.getInt("child") %></td>
                    <td><%= rs.getString("roomType") %></td>
                    <td><%= rs.getInt("totalGuests") %></td>
                    <td>RS.<%= rs.getInt("price") %></td>
                    <td>Confirmed</td> <!-- Display 'Confirmed' status -->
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
    </section>
    <div class="made-with-love">
        Made with <i class="fa fa-heart"></i> by
        <a target="_blank" href="#">Tejas</a>
    </div>
</body>
</html>
